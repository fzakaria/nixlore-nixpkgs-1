From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Sun, 13 Apr 2025 22:30:35 +0000
Message-ID: <389737.rc2041231177@nixpkgs.nixlore.dev>
In-Reply-To: <389737.rc2041203539@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev> <389737.rc2041203539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#discussion_r2041231177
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

Issue is that this needs to be inside the source tree, which means (unless I'm mistaken about how it works) *symlinkJoin* and *linkFarm* won't help much.
The former because it's built to merge output trees and it would need to happen as part of passing *src*, and therefore would make the `yq --inplace` work on symlinks and I'm not sure how well that'd work (it might try to write to the target which'd err out with EPERM).
The latter would just create a tree which'd still need to be merged into *src* which again sounds tricky.

I'll see if it still builds with symlinks since that's a cheap `ln -s` rather than `cp -r` which might speed up builds.

(if I'm mistaken about anything above *please* tell me ^^)
