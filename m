From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop,electron: fix cross build
Date: Fri, 10 May 2024 15:50:29 +0000
Message-ID: <308196.rc1596923905@nixpkgs.nixlore.dev>
In-Reply-To: <308196.rc1596911020@nixpkgs.nixlore.dev>
References: <308196@nixpkgs.nixlore.dev> <308196.rc1596911020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308196#discussion_r1596923905
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/default.nix b/pkgs/applications/networking/instant-messengers/element/keytar/default.nix
> @@ -31,6 +31,17 @@ in stdenv.mkDerivation rec {
> [...]
> +    export -f pkg-config
> +  '';
> +
> +  # https://nodejs.org/api/os.html#osarch
> +  npmFlagsArray = [ "--arch=${if stdenv.hostPlatform.parsed.cpu.arch == "i686" then "ia32"
> +                             else if stdenv.hostPlatform.parsed.cpu.arch == "x86_64" then "x64"
> +                             else if stdenv.hostPlatform.parsed.cpu.arch == "aarch64" then "arm64"
> +                             else stdenv.hostPlatform.parsed.cpu.arch}" ];

Looks like this was the wrong attribute to begin with. Changed it to `.name`. I am surprised it worked at all.
