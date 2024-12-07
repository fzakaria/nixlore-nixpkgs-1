From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry_mac: fix strictDeps
Date: Sat, 07 Dec 2024 08:47:08 +0000
Message-ID: <361859.rc1874372759@nixpkgs.nixlore.dev>
In-Reply-To: <361859.rc1873629084@nixpkgs.nixlore.dev>
References: <361859@nixpkgs.nixlore.dev> <361859.rc1873629084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361859#discussion_r1874372759
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
> @@ -38,10 +38,16 @@ stdenv.mkDerivation rec {
>      (allow process-exec (literal "/usr/libexec/PlistBuddy"))
>    '';
>  
> +  strictDeps = true;
>    nativeBuildInputs = [ autoreconfHook makeBinaryWrapper texinfo ];
>    buildInputs = [ libassuan libgpg-error libiconv Cocoa ];

Good point, I pushed a new commit. I was able to remove the entire buildInputs thanks to the Darwin SDK refactor.
