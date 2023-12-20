From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-frontend: refactor into a FOD
Date: Wed, 20 Dec 2023 23:12:46 +0000
Message-ID: <275736.rc1433268367@nixpkgs.nixlore.dev>
In-Reply-To: <275736.rc1433261697@nixpkgs.nixlore.dev>
References: <275736@nixpkgs.nixlore.dev> <275736.rc1433261697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275736#discussion_r1433268367
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/vikunja/frontend.nix b/pkgs/servers/web-apps/vikunja/frontend.nix
> @@ -1,26 +1,13 @@
> [...]
> -
> -  installPhase = ''
> -    runHook preInstall
> -
> -    mkdir -p $out/
> -    cp -r * $out/
> +  url = "https://dl.vikunja.io/frontend/${pname}-${version}.zip";
> +  hash = "sha256-mMfK+58nN014ta09/mTbz/6BgQIBj6DqJSPaRtGZ3A8=";

the prior hash was using fetchurl, which stored the archive. This one hashes the unpacked results
