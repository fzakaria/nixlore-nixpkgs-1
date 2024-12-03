From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 01:26:15 +0000
Message-ID: <317026.rc1866851328@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866851328
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder.rs b/pkgs/by-name/in/install-grub-ng/src/builder.rs
> @@ -0,0 +1,153 @@
> [...]
> +            fs::set_permissions(&grub, fs::Permissions::from_mode(0o700))?;
> +        }
> +
> +        // Discover whether the bootPath is on the same filesystem as / and
> +        // /nix/store.  If not, then all kernels and initrds must be copied
> +        // to the bootPath.
> +        if let Ok(metadata) = config.boot_path.metadata() {
> +            if metadata.st_dev() != Path::new("/nix/store").metadata()?.st_dev() {

The nix store can technically be at a different path, ideally it would be passed in via the config using `builtins.storeDir`.
Just a TODO would be ok for now.
