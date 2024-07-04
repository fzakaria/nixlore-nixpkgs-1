From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Thu, 04 Jul 2024 21:00:32 +0000
Message-ID: <288931.rc1666061328@nixpkgs.nixlore.dev>
In-Reply-To: <288931.rc1661563037@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.rc1661563037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1666061328
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +        else if isAarch64 then
> +          "arm64"
> +        else
> +          throw "${pname}-${version} does not support ${parsed.cpu.arch} architecture";
> +    in
> +    ''
> +      runHook preBuild
> +      xcodebuild -arch ${arch} -configuration Release SYMROOT="./output" build

Resolved on most latest push!
