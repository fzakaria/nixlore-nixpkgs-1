From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-top: init 0.3.0
Date: Sat, 06 Jul 2024 22:17:33 +0000
Message-ID: <325117.rc1667470719@nixpkgs.nixlore.dev>
In-Reply-To: <325117.rc1667440794@nixpkgs.nixlore.dev>
References: <325117@nixpkgs.nixlore.dev> <325117.rc1667440794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325117#discussion_r1667470719
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-top/default.nix b/pkgs/tools/package-management/nix-top/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    ruby
> +  ];
> +
> +  installPhase = ''

You are overwriting the install phase but not re-adding the hooks which is going to lead to preInstallPhase and postInstallPhase (and possible something else) to fail.
runHook is necessary.
