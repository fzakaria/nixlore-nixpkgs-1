From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] miniupnpc: 2.2.7 -> 2.2.8, again
Date: Fri, 12 Jul 2024 06:10:11 +0000
Message-ID: <326402.rc1675365483@nixpkgs.nixlore.dev>
In-Reply-To: <326402.patch.f67cebe1cf6c@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev> <326402.patch.f67cebe1cf6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402#discussion_r1675365483
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pshs/package.nix b/pkgs/by-name/ps/pshs/package.nix
> @@ -8,38 +8,47 @@
> [...]
> +  strictDeps = true;
> +
>    # SSL requires libevent at 2.1 with ssl support
>    configureFlags = [ "--disable-ssl" ];
>  
> +  __structuredAttrs = true;
> +
> +  passthru.updateScript = nix-update-script { };

Is this really needed? Updating this package should be trivial for both `nix{,pkgs}-update`.
