From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 00:21:26 +0000
Message-ID: <317026.rc1866795461@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866795461
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder.rs b/pkgs/by-name/in/install-grub-ng/src/builder.rs
> @@ -0,0 +1,153 @@
> [...]
> +                }
> +                Password::Plain(password) => {
> +                    writeln!(&mut self.inner, "password {name} {password}")?
> +                }
> +            }
> +        }
> +
> +        let usernames = self.config.users.0.keys().copied().collect::<Vec<_>>();

style nit: IMO Turbofish is best left alone in its natural habitat (this seems more common as a pattern to me):
```suggestion
        let usernames: Vec<_> = self.config.users.0.keys().copied().collect();
```
