From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 01:21:24 +0000
Message-ID: <317026.rc1866848361@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866848361
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder/install.rs b/pkgs/by-name/in/install-grub-ng/src/builder/install.rs
> @@ -0,0 +1,456 @@
> [...]
> +        Ok(self)
> +    }
> +
> +    fn append_prepare_config(&self) -> Result<()> {
> +        let extra_prepare_config = self
> +            .config
> +            .extra_prepare_config
> +            .replace("@bootPath@", &self.config.boot_path.to_string_lossy());

The "lossy" `Path` funcs shouldn't be used, especially when we're already in a function returning a `Result`.
And we don't need to allocate a `String` to then use it as a `&str`:
```suggestion
        let boot_path = self
                .config
                .boot_path
                .to_str()
                .ok_or_else(|| eyre!("boot path is not valid UTF-8: {}", ))?;

        let extra_prepare_config = self
            .config
            .extra_prepare_config
            .replace("@bootPath@", boot_path);
```
