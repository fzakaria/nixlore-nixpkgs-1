From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Wed, 10 Jan 2024 22:56:44 +0000
Message-ID: <273807.rc1448082319@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1428814298@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1428814298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1448082319
X-GitHub-Login: h7x4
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


This seems like they are saying these are the defaults: https://github.com/heimdal/heimdal/blob/cb9a13032285ee9a20507f21c44b67a547a9996c/ChangeLog.2002#L383-L389. I have removed the flags.
