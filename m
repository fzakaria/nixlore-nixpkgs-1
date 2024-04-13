From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sat, 13 Apr 2024 09:27:51 +0000
Message-ID: <302136.rc1563897771@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1557903740@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1557903740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1563897771
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +in
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "firefly-iii";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://github.com/firefly-iii/firefly-iii/releases/download/v${version}/FireflyIII-v${version}.zip";

I tried building it from source and while I still think it's possible it seems like quite a lot of work and boilerplate. As of the latest version, the project is no longer only composer but needs npm as well to build the frontend. So we would need to somehow split the project into front- and backend, build those using buildNPM and buildComposer and the merge them again somehow. As I said I think it should be possible but not trivial.
