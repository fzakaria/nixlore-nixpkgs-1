From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 01:05:41 +0000
Message-ID: <317026.rc1866836504@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866836504
X-GitHub-Login: ThinkChaos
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

Short and (hopefully) clearer messages:
```suggestion
        bail!("Missing argv[1]: config file")
    };
    let Some(default_config) = args.next() else {
        bail!("Missing argv[2]: default config file")
```
