From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve error messages by removing `checkDependencyList` in `stdenv.mkDerivation`
Date: Tue, 05 Mar 2024 23:14:26 +0000
Message-ID: <293560.rc1513611755@nixpkgs.nixlore.dev>
In-Reply-To: <293560@nixpkgs.nixlore.dev>
References: <293560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293560#discussion_r1513611755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pict-rs/default.nix b/pkgs/servers/web-apps/pict-rs/default.nix
> @@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
>    PROTOC_INCLUDE = "${protobuf}/include";
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks ];
> +  buildInputs = lib.optionals stdenv.isDarwin (builtins.attrValues darwin.apple_sdk.frameworks);

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
```
This was Security before in https://github.com/NixOS/nixpkgs/commit/71632b0dace3db1ac9a1a459e49b2f52a018861c and likely should still be that
