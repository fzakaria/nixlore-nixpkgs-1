From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] innoextract: modernize, change source, adopt
Date: Fri, 11 Dec 2026 21:23:45 +0000
Message-ID: <600909.rc4894112881@nixpkgs.nixlore.dev>
In-Reply-To: <600909.patch.1785252d1fc7@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev> <600909.patch.1785252d1fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909#discussion_r4894112881
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211212345.VOxU2uH-Eg6VNNLPqj4Ws67c1nYXUMxYk3rEWFvJIos@z>

> diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
> @@ -2,64 +2,73 @@
> [...]
> -  withGog ? false,
> -  unar ? null,
> -  unstableGitUpdater,
> +  nix-update-script,
> +  unar,
> +  versionCheckHook,
> +  xz,
> +  withGog ? true,

`pkgsStatic.innoextract` fails eval due to transitive dependency `linux-pam`. So maybe default it as `!stdenv.hostPlatform.isStatic`
