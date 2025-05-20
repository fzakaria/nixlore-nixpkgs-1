From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Tue, 20 May 2025 08:27:42 +0000
Message-ID: <405028.rc2097320053@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2097320053
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -1,28 +1,145 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-IHaUeAlNVOrVbb376zvicm+Twwh1Yx54BFTEMt0MHm4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    wrapGAppsHook4
> +    wrapQtAppsHook

To avoid triple-wrapping the binary, set `dontWrapGApps = true;`, `dontWrapQtApps = true;`, and add the wrapper arguments manually. Search for `dontWrapQtApps = true;` in pkgs/by-name for examples
