From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 00:23:14 +0000
Message-ID: <317026.rc1866796469@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866796469
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder.rs b/pkgs/by-name/in/install-grub-ng/src/builder.rs
> @@ -0,0 +1,153 @@
> [...]
> +                &mut self.inner,
> +                r#"set superusers="{}""#,
> +                usernames.join(" ")
> +            )?;
> +        }
> +
> +        if let Some(store) = &self.grub_store {
> +            writeln!(&mut self.inner, r"{}", store.search)?;

style nit:
```suggestion
            writeln!(&mut self.inner, "{}", store.search)?;
```
