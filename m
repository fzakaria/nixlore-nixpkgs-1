From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melonloader-installer: init at 4.3.0
Date: Mon, 24 Feb 2025 18:12:19 +0000
Message-ID: <384656.rc1968181902@nixpkgs.nixlore.dev>
In-Reply-To: <384656.patch.0bf80ef43463@nixpkgs.nixlore.dev>
References: <384656@nixpkgs.nixlore.dev> <384656.patch.0bf80ef43463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384656#discussion_r1968181902
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melonloader-installer/package.nix b/pkgs/by-name/me/melonloader-installer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  nugetDeps = ./deps.json;
> +  selfContainedBuild = true;
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = with lib; {

Regarding this and the following suggestions: is there a convention that recommends limiting `with` statements? I did my best to look through the conventions for writing packages but I am sure I missed some 😅
