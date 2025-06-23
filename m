From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 03:21:58 +0000
Message-ID: <416840.rc2160646856@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2160634766@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2160634766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2160646856
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -584,6 +516,163 @@ in
> [...]
> +              type =
> +                with types;
> +                nullOr (enum [
> +                  "host"
> +                  "subnet"
> +                  "class"
> +                ]);
> +              default = null;

```
❯ postconf -d | grep mynetworks_style
postconf: warning: open /etc/postfix/master.cf: No such file or directory
mynetworks_style = ${{$compatibility_level} <level {2} ? {subnet} : {host}}
```
Leaving things nullable allows defaulting to whatever postfix uses as the default.
