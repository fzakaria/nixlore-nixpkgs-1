From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: add `--strip-debug` flag to `llvm-strip`
Date: Sat, 21 Jun 2025 11:11:47 +0000
Message-ID: <417717.r2947737953@nixpkgs.nixlore.dev>
In-Reply-To: <417717@nixpkgs.nixlore.dev>
References: <417717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417717#pullrequestreview-2947737953
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by applying the following patch to master (fails) and this PR (succeeds):
```diff
diff --git a/nixos/tests/opensnitch.nix b/nixos/tests/opensnitch.nix
index 46366b8ec5c1..7cc0866da8c2 100644
--- a/nixos/tests/opensnitch.nix
+++ b/nixos/tests/opensnitch.nix
@@ -73,13 +73,22 @@ in
       server.wait_for_unit("caddy.service")
       server.wait_for_open_port(80)
     ''
-    + lib.concatLines (
+    + (lib.concatLines (
       map (m: ''
         client_blocked_${m}.wait_for_unit("opensnitchd.service")
         client_blocked_${m}.fail("curl http://server")
 
         client_allowed_${m}.wait_for_unit("opensnitchd.service")
         client_allowed_${m}.succeed("curl http://server")
-      '') monitorMethods
+      '') monitorMethods)
+      + ''
+        # make sure the kernel modules were actually properly loaded
+        client_blocked_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch\.o'")
+        client_blocked_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch-procs\.o'")
+        client_blocked_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch-dns\.o'")
+        client_allowed_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch\.o'")
+        client_allowed_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch-procs\.o'")
+        client_allowed_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch-dns\.o'")
+      ''
     );
 }
```

Adding this change to the nixos test and adding a passthru test to the kernel module seems simple-ish. But that can well happen as a follow-up, for now i'd love to get this merged to resolve the issues :)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
