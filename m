From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Thu, 07 Aug 2025 13:11:49 +0000
Message-ID: <335682.rc2260285022@nixpkgs.nixlore.dev>
In-Reply-To: <335682.rc2257500966@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.rc2257500966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r2260285022
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -9,56 +9,50 @@ fixCmakeFiles() {
> [...]
> -    fi
> -
> -    if [ -z "${dontFixCmake-}" ]; then
> -        fixCmakeFiles .
> +# The docdir flag needs to include PROJECT_NAME as per GNU guidelines,
> +# try to extract it from CMakeLists.txt.
> +parseShareDocName() {
> +    local cmakeLists="${1:-$cmakeDir/CMakeLists.txt}"

Applied.
