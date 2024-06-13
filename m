From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Thu, 13 Jun 2024 15:46:58 +0000
Message-ID: <317781.rc1638443328@nixpkgs.nixlore.dev>
In-Reply-To: <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1638443328
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  patches = [ ./environment-variable-tools.patch ];
> +
> +  nativeBuildInputs = [
> +    openssl
> +    python3
> +  ];
> +
> +  buildInputs = [ openssl ];

we're not confident about putting openssl in both the buildInputs and nativeBuildInput, but it does work for all native/cross build configurations.

we tested:

- if not in buildInputs, then all cross builds fail
- if not in nativeBuildInputs, then cross builds with clang fail
- just defining openssl dependency in depsBuildBuild also fails in cross builds
