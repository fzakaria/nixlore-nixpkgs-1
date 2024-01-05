From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Fri, 05 Jan 2024 22:12:03 +0000
Message-ID: <278162.rc1443418867@nixpkgs.nixlore.dev>
In-Reply-To: <278162.patch.c6e364758ca4@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev> <278162.patch.c6e364758ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#discussion_r1443418867
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt-mirror/package.nix b/pkgs/by-name/ap/apt-mirror/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apt-mirror";
> +    repo = "apt-mirror";
> +    rev = finalAttrs.version;
> +    hash = "sha256-GNsyXP/O56Y+8QhoSfMm+ig5lK/K3Cm085jxRt9ZRmI=";
> +  };
> +
> +  nativeBuildInputs = [ perl ];

the reason why autoPatchShebangs didn't work, because this needs to be `buildInputs`

here is copy from nixpkgs manual
https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-overview
```
Add dependencies to nativeBuildInputs if they are executed during the build:
```
