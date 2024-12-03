From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 01:27:14 +0000
Message-ID: <317026.rc1866851997@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866851997
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder/appearance.rs b/pkgs/by-name/in/install-grub-ng/src/builder/appearance.rs
> @@ -0,0 +1,185 @@
> [...]
> +
> +        let mut target = PathBuf::from("background");
> +
> +        let ext = if let Some(ext) = splash_image.extension() {
> +            if ext == "jpg" {
> +                "jpeg".into()
> +            } else {
> +                ext.to_string_lossy()

Please replace `lossy` with an error since it's easy here.
