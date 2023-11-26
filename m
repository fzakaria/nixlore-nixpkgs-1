From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-web: 0.1.0 -> 0.2.0
Date: Sun, 26 Nov 2023 20:06:31 +0000
Message-ID: <269716.rc1405469353@nixpkgs.nixlore.dev>
In-Reply-To: <269716.rc1404653761@nixpkgs.nixlore.dev>
References: <269716@nixpkgs.nixlore.dev> <269716.rc1404653761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269716#discussion_r1405469353
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-web/package.nix b/pkgs/by-name/ni/nix-web/package.nix
> @@ -3,24 +3,26 @@
>  , fetchFromGitea
>  , pkg-config
>  , openssl
> -, nix
> +, nixVersions
> +, nixVersion ? "nix_2_17"

I actually tried doing this at first, but an input called `nix` gets passed the default nix version, so I started doing this... but actually, I can just call it `nixPackage ? nixVersions.nix_2_17`. How's that?
