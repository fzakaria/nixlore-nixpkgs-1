From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 09:32:41 +0000
Message-ID: <296127.rc1528181383@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1526542273@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1526542273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528181383
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    ++ optional pulseSupport libpulseaudio
> +    ++ optional libvaSupport libva;
> +
> +  rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
> +  binpath = makeBinPath deps;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "ProtonMail-desktop";

changed to proton-mail so it's usable in the URL and becaus that's the main program delivered. No conflicts with other packages. Maintainer change extracted to separate commit.
