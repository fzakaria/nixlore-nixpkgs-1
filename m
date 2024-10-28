From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] forgejo: 7.0.9 -> 7.0.10
Date: Mon, 28 Oct 2024 17:51:35 +0000
Message-ID: <351932.c2442252031@nixpkgs.nixlore.dev>
In-Reply-To: <351932@nixpkgs.nixlore.dev>
References: <351932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351932#issuecomment-2442252031
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs something like:

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86fc821111e2..7784ea70e472 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30693,6 +30693,10 @@ with pkgs;
 
   fontpreview = callPackage ../applications/misc/fontpreview { };
 
+  forgejo = callPackage ../by-name/fo/forgejo/package.nix {
+    # buildGoModule = buildGo123Module;
+  };
+
   fossil = callPackage ../applications/version-management/fossil {
     sqlite = sqlite.override { enableDeserialize = true; };
   };
```

Just as a fyi:
Even with by-name packages, we override stuff like that in `all-packages.nix` and not in the package definition itself so our override interfaces stays intact.
See https://github.com/NixOS/nixpkgs/pull/348925#issuecomment-2418187539

---

Also, please fix the commit message.
The package is called `forgejo` in `24.05`, not `forgejo-lts`.

But take your time. This isn't urgent.

Yes, this is a security release, but its severity isn't that high and it will take a fair time until this reaches our `nixos-24.05` `nixos-24.05-small` channels anyway.
