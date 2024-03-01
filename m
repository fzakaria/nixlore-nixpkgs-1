From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Fri, 01 Mar 2024 22:35:26 +0000
Message-ID: <287565.rc1509640823@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1501866599@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1501866599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1509640823
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/backend.nix b/pkgs/servers/pingvin-share/backend.nix
> @@ -0,0 +1,50 @@
> [...]
> +buildNpmPackage {
> +  pname = "pingvin-share-backend";
> +  inherit version;
> +
> +  src = "${src}/backend";
> +
> +  postPatch = ''
> +    cp ${./backend-package-lock.json} package-lock.json

During my tests I ran into the error `Error: getaddrinfo EAI_AGAIN github.com` which has been fixed with with the custom lockfiles (patched with `npm-lockfile-fix`)
