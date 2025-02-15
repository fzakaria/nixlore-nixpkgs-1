From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kappanhang: clean up and provide update script
Date: Sat, 15 Feb 2025 21:32:10 +0000
Message-ID: <382022.rc1957194855@nixpkgs.nixlore.dev>
In-Reply-To: <382022.patch.37005bb16018@nixpkgs.nixlore.dev>
References: <382022@nixpkgs.nixlore.dev> <382022.patch.37005bb16018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382022#discussion_r1957194855
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kappanhang/package.nix b/pkgs/by-name/ka/kappanhang/package.nix
> @@ -22,12 +23,14 @@ buildGoModule rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ pulseaudio ];
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

See your other PRs, there is no indication this is needed here. There wasn't any r-ryantm PR, yet, but that's because upstream was also not updated, yet.
