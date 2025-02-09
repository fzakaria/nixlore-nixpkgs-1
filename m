From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.8.6 -> 1.9.0
Date: Sun, 09 Feb 2025 22:46:18 +0000
Message-ID: <379858.rc1948258418@nixpkgs.nixlore.dev>
In-Reply-To: <379858.patch.4dc9c3973f49@nixpkgs.nixlore.dev>
References: <379858@nixpkgs.nixlore.dev> <379858.patch.4dc9c3973f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379858#discussion_r1948258418
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,28 +1,27 @@
> [...]
> +      "https://github.com/mas-cli/mas/releases/download/v${version}/mas-${version}.pkg";
> +    hash = "sha256-MiSrCHLby3diTAzDPCYX1ZwdmzcHwOx/UJuWrlRJe54=";
>    };
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [ libarchive p7zip ];
> +
> +  unpackPhase = ''

add `runHook {pre,post}Unpack`?
