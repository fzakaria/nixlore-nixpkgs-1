From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpm-cmake: Set CURRENT_CPM_VERSION; adopt; format
Date: Sat, 09 Nov 2024 19:35:18 +0000
Message-ID: <354654.rc1835496317@nixpkgs.nixlore.dev>
In-Reply-To: <354654.rc1835442366@nixpkgs.nixlore.dev>
References: <354654@nixpkgs.nixlore.dev> <354654.rc1835442366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354654#discussion_r1835496317
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cpm-cmake/default.nix b/pkgs/development/tools/cpm-cmake/default.nix
> @@ -14,6 +14,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      hash = "sha256-KIRVztkE72juIgXquZlC6AYo78QKHBD7iCvCa+ri66k=";
>    };
>  
> +  patchPhase = ''
> +    substituteInPlace cmake/CPM.cmake \
> +      --replace-fail "set(CURRENT_CPM_VERSION 1.0.0-development-version)" "set(CURRENT_CPM_VERSION ${finalAttrs.version})"

Yep. They have a release artifact that's literally CPM.cmake (the file) with the version set.

While it's theoretically possible to use that, I feel like building it from source is better, since we need the source anyway to get the documentation, and I'm not sure if the update script knows how to deal with release artifacts.
