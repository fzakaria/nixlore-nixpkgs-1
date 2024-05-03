From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.12.4-alpha
Date: Fri, 03 May 2024 03:39:13 +0000
Message-ID: <302886.rc1588635430@nixpkgs.nixlore.dev>
In-Reply-To: <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
References: <302886@nixpkgs.nixlore.dev> <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302886#discussion_r1588635430
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-terminal/default.nix b/pkgs/applications/blockchains/lightning-terminal/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    cp -r ${app}/app/build/* $PWD/source/app/build
> +  '';
> +
> +  postInstall = ''
> +    cp -r $out/bin/* $out/
> +  '';
> +
> +  meta = with lib; {

If possible, this should specify a mainProgram so that the package is usable by `nix run` - this should be the binary the average user would be most likely to execute when thinking of lightning terminal
