From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universal-android-debloater: 1.1.0 -> 1.1.2; modernize derivation
Date: Sun, 16 Mar 2025 21:48:36 +0000
Message-ID: <390269.rc1997738895@nixpkgs.nixlore.dev>
In-Reply-To: <390269.patch.3066c999d2ac@nixpkgs.nixlore.dev>
References: <390269@nixpkgs.nixlore.dev> <390269.patch.3066c999d2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390269#discussion_r1997738895
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
> @@ -42,39 +44,44 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  nativeCheckInputs = [
> -    clang
> -  ];
> +  nativeCheckInputs = [ clang ];
>  
>    preCheck = ''
>      export HOME="$(mktemp -d)"

Could use writableTmpDirAsHomeHook
