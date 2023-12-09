From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Sat, 09 Dec 2023 21:13:02 +0000
Message-ID: <273098.rc1421571636@nixpkgs.nixlore.dev>
In-Reply-To: <273098.rc1421508511@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.rc1421508511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1421571636
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -127,10 +130,23 @@ let
> [...]
> -      for file in $(find . -type f \( -name \*.node -o -name ${pname} -o -name \*.so\* \) ); do
> +      for file in $(find . -type f \( -name \*.node -o -name ${pname} -o -name git -o -name git-\* -o -name scalar -o -name \*.so\* \) ); do
>          patchelf --set-rpath ${libPath}:$out/share/${pname} $file || true
>        done
>        popd
> +
> +      pushd $out/share/${pname}/resources/app.asar.unpacked/git
> +      for dir in bin lib libexec share; do

I overlooked this, it should be fine now.
