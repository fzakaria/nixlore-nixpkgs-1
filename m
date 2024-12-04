From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Wed, 04 Dec 2024 16:15:39 +0000
Message-ID: <317026.rc1869876612@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1866836504@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1866836504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1869876612
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/main.rs b/pkgs/by-name/in/install-grub-ng/src/main.rs
> @@ -0,0 +1,38 @@
> [...]
> +
> +fn main() -> Result<()> {
> +    let mut args = std::env::args();
> +    let Some(config_file) = args.nth(1) else {
> +        bail!("Config file not given: expected it to be the first argument")
> +    };
> +    let Some(default_config) = args.next() else {
> +        bail!("Default config not given: expected it to be the second argument")

IMO this is too brief — we don't live in an era constrained by storage sizes anymore so might as well give the user longer but more helpful error messages
