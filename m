From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 20:14:25 +0000
Message-ID: <388463.rc2153089344@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc1999435642@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc1999435642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2153089344
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
> @@ -4,7 +4,7 @@
>    fetchFromGitHub,
>    autoreconfHook,
>    pkg-config,
> -  dovecot,
> +  dovecot_2_3, # this plugin is part of dovecot from 2.4 onwards

since [6f9f9833685a443fa3b12803fd51877a108fd569](https://github.com/NixOS/nixpkgs/commit/6f9f9833685a443fa3b12803fd51877a108fd569), you need to use `environment.systemPackages` to add Dovecot modules

so it's probably still doable to assert this, but I'd need to check `systemPackages`, which is not an ideal solution and I think it's fine if an extra package ends up in there... honestly not sure if Dovecot 2.4 would pick up 2.3 plugins and what its reaction would be - I'll give it a try & report back
