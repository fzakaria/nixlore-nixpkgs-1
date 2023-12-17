From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sun, 17 Dec 2023 08:49:42 +0000
Message-ID: <273807.rc1429077966@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1428814298@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1428814298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1429077966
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

`configure.ac` seems to not specify defaults but remove the `/usr/heimdal` prefix, if it is set? Not confident I'm reading this correctly

https://github.com/heimdal/heimdal/blob/3253c49544eacb33d5ad2f6f919b0696e5aab794/configure.ac#L27-L30
