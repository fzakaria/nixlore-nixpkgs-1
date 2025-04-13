From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Sun, 13 Apr 2025 23:32:33 +0000
Message-ID: <389737.rc2041244106@nixpkgs.nixlore.dev>
In-Reply-To: <389737.rc2041203539@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev> <389737.rc2041203539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#discussion_r2041244106
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
> @@ -72,20 +101,31 @@ let
> [...]
> +        yq eval-all --inplace '[ select(fileIndex == 0),select(fileIndex == 1) ] | .[0].directories += .[1] | .[0]' buf.work.yaml - <<"END"
> +        ${builtins.toJSON (builtins.attrNames generatedSrc.protobufDeps)}
> +        END
> +        ${lib.concatLines (
> +          lib.flip lib.mapAttrsToList generatedSrc.protobufDeps (
> +            name: dep: "cp -r ${fetchProtobufDep dep} ${name}"
> +          )
> +        )}

My idea was to do something like this
```nix
let
  ...
  protobufDeps = linkFarm "zitadel-protobuf-deps" (lib.mapAttrsToList (name: dep: { inherit name; path = fetchProtobufDep dep; }) generatedSrc.protobufDeps);
  ...
  cp -r "${protobufDeps}"/* ./
```
So we don't have to end up generating bash. But it's not the end of the world and if you don't like that I'd at least more like the inner expression to be extracted into a variable so the code to parse is less dense
