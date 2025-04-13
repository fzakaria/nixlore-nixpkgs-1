From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Sun, 13 Apr 2025 22:41:54 +0000
Message-ID: <389737.rc2041233224@nixpkgs.nixlore.dev>
In-Reply-To: <389737.rc2041203539@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev> <389737.rc2041203539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#discussion_r2041233224
X-GitHub-Login: benaryorg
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

The `ln -s` version builds nicely, so I'll resolve this, feel free to reopen though if you can think of a different approach that I failed to see (especially in regards to *symlinkJoin* and *linkFarm*.
