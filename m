From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: init at 0.5.0
Date: Sun, 14 Jul 2024 19:54:54 +0000
Message-ID: <326692.rc1677195723@nixpkgs.nixlore.dev>
In-Reply-To: <326692.patch.d41bae0f1479@nixpkgs.nixlore.dev>
References: <326692@nixpkgs.nixlore.dev> <326692.patch.d41bae0f1479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326692#discussion_r1677195723
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  extraPkgs = pkgs: [
> +    pkgs.xsel
> +    pkgs.xclip
> +    pkgs.mtdev

I would like if this would also include the neccessary jdk for the minecraft server.
This way i don't need to always first start a nix shell, before running the the Server.
```suggestion
    pkgs.mtdev
    pkgs.jdk17 # Minecraft server
```
If you don't own Minecraft to confirm that the jdk version is still correct, i am offering myself as an additional Maintainer for this package. (Though just starting the server should be enough)
