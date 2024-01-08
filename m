From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Mon, 08 Jan 2024 19:09:48 +0000
Message-ID: <273807.rc1445177023@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1428814298@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1428814298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1445177023
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -1,65 +1,119 @@
> [...]
> +    unzip
> +    which
> +  ];
>  
> -  ## ugly, X should be made an option
>    configureFlags = [
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"

> I'm not able to reproduce the `/var/user` thing. I've tried grepping through `result` with `rg --binary "/var/user"`. Do you mind writing up the commands you used to find these?

```
% nix run nixpkgs#nixpkgs-review pr 273807
 [...]
[nix-shell:~/.cache/nixpkgs-review/pr-273807/results/heimdal]$ strings lib/libkrb5.so | grep /var/user
FILE:/var/user/%{euid}/client.keytab
```
