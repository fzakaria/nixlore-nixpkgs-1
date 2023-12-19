From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: fix sandbox issue with /bin/echo
Date: Tue, 19 Dec 2023 02:37:42 +0000
Message-ID: <275232.rc1430840022@nixpkgs.nixlore.dev>
In-Reply-To: <275232.patch.552ffb31c20d@nixpkgs.nixlore.dev>
References: <275232@nixpkgs.nixlore.dev> <275232.patch.552ffb31c20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275232#discussion_r1430840022
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -107,6 +108,7 @@ rustPlatform.buildRustPackage rec {
>  
>    postPatch = lib.optionalString stdenv.isDarwin ''
>      substituteInPlace scripts/create_bundle.sh --replace target/mac/ $out/Applications/
> +    substituteInPlace scripts/create_bundle.sh --replace /bin/echo ${coreutils}/bin/echo

```suggestion
    substituteInPlace scripts/create_bundle.sh \
      --replace target/mac/ $out/Applications/ \
      --replace /bin/echo ${coreutils}/bin/echo
```
