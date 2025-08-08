From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: add tags to go check
Date: Fri, 08 Aug 2025 06:47:42 +0000
Message-ID: <387742.c3166761499@nixpkgs.nixlore.dev>
In-Reply-To: <387742@nixpkgs.nixlore.dev>
References: <387742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387742#issuecomment-3166761499
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce you issue on current nixpkgs master. I've added the additional tags

```diff
diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 149737474d5f..99ed8a0be767 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -76,6 +76,9 @@ buildGoModule {
 
   tags = [
     "ts_include_cli"
+    "ts_omit_aws"
+    "ts_omit_bird"
+    "ts_omit_kube"
   ];
```

and I'm seeing the following in the build log:

```
# tailscale.com/ipn/store/awsstore
package tailscale.com/ipn/store/awsstore: build constraints exclude all Go files in /build/source/ipn/store/awsstore
FAIL    tailscale.com/ipn/store/awsstore [setup failed]
```

So the tag propagation seems to work fine here.

Also confirmed these tests are executed when the tags aren't present:

```
ok      tailscale.com/ipn/store/awsstore        0.006s
```

Can you confirm this is still an issue?
