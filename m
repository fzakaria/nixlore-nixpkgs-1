From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 01:09:38 +0000
Message-ID: <317026.rc1866839248@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866839248
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/main.rs b/pkgs/by-name/in/install-grub-ng/src/main.rs
> @@ -0,0 +1,38 @@
> [...]
> +    let document_file = std::fs::read_to_string(config_file)?;
> +    let document = Document::parse(&document_file)?;
> +
> +    let config = Config::new(&document)?;
> +
> +    eprintln!("updating GRUB 2 menu...");
> +
> +    std::env::set_var("PATH", config.path);

```suggestion
    // TODO: move this to the wrapper script
    std::env::set_var("PATH", config.path);
```
