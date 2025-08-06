From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Wed, 06 Aug 2025 21:17:57 +0000
Message-ID: <335682.rc2258325415@nixpkgs.nixlore.dev>
In-Reply-To: <335682.rc2257500966@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.rc2257500966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r2258325415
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

My motivation is to offer a way for developers to construct the default CMake flags without running `cmakeConfigurePhase`. (I don't want to guarentee the stability, as we are likely to change it when adding structual `cmakeDefinitions` support.)

Maybe I should refrain from making the `CMakeLists.txt` path specifiable when calling `parseShareDocName`. Would that help?
