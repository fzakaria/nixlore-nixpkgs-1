From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Thu, 10 Oct 2024 07:31:14 +0000
Message-ID: <340606.rc1794845108@nixpkgs.nixlore.dev>
In-Reply-To: <340606.rc1794618240@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.rc1794618240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1794845108
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  npmBuildScript = "tsc";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    substituteInPlace Makefile --replace-fail '7z a -tzip' 'zip -r'
> +    make krohnkite-${version}.kwinscript
> +    kpackagetool6 --type=KWin/Script --install=krohnkite-${version}.kwinscript --packageroot=$out/share/kwin/scripts

Thanks for noticing this. I'll update the package and have a proper look at this over the next couple days.
