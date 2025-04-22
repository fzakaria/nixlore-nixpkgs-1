From: "xarvex" <xarvex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix error & hang at startup when using system vencord
Date: Tue, 22 Apr 2025 18:34:50 +0000
Message-ID: <399932.c2822161210@nixpkgs.nixlore.dev>
In-Reply-To: <399932@nixpkgs.nixlore.dev>
References: <399932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399932#issuecomment-2822161210
X-GitHub-Login: xarvex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to provide that `package.json` file so the validity check passes, probably best done in the vencord derivation. This is the override from my config that got things working:
```nix
prev.vesktop.override {
  vencord = prev.vencord.overrideAttrs (o: {
    postInstall =
      (o.postInstall or "")
      + ''
        cp package.json $out
      '';
  });
}
```

So, I think it would be best to add to the `installPhase` in the vencord derivation. I have a local branch with this done, but I don't want to step on anyone's toes and make a PR when this already exists.

This is the patch with that said:
```patch
diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 6c1dc3119ee9..4bf2d603d860 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    cp package.json $out
     cp -r dist/${lib.optionalString buildWebExtension "chromium-unpacked/"} $out
 
     runHook postInstall
```
