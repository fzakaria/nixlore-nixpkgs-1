From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: clean up colliding files
Date: Tue, 26 Dec 2023 20:56:09 +0000
Message-ID: <276940.rc1436611114@nixpkgs.nixlore.dev>
In-Reply-To: <276940.patch.b3a184a4aabf@nixpkgs.nixlore.dev>
References: <276940@nixpkgs.nixlore.dev> <276940.patch.b3a184a4aabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276940#discussion_r1436611114
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/lean4/default.nix b/pkgs/applications/science/logic/lean4/default.nix
> @@ -31,6 +31,11 @@ stdenv.mkDerivation rec {
>      patchShebangs stage0/src/bin/ src/bin/
>    '';
>  
> +  postInstall = ''
> +    mkdir -p $out/share/doc/lean4
> +    mv $out/LICENSE* $out/share/doc/lean4
> +  '';
> +

Would you mind using the following instead?
```diff
--- a/pkgs/applications/science/logic/lean4/default.nix
+++ b/pkgs/applications/science/logic/lean4/default.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DUSE_GITHASH=OFF"
+    "-DINSTALL_LICENSE=OFF"
   ];
```
