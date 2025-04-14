From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Mon, 14 Apr 2025 11:45:27 +0000
Message-ID: <389737.rc2041975408@nixpkgs.nixlore.dev>
In-Reply-To: <389737.rc2041202979@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev> <389737.rc2041202979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#discussion_r2041975408
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
> @@ -72,20 +101,31 @@ let
> [...]
> 
>        buildPhase = ''
> +        runHook preBuild
> +
> +        yq --inplace '.deps = []' proto/buf.yaml
> +        yq --inplace '.deps = []' proto/buf.lock
> +        yq eval-all --inplace '[ select(fileIndex == 0),select(fileIndex == 1) ] | .[0].directories += .[1] | .[0]' buf.work.yaml - <<"END"
> +        ${builtins.toJSON (builtins.attrNames generatedSrc.protobufDeps)}

Darn, GitHub only refreshed the rest of the PR, not the discussion.

Fast forward half an hour of debugging, give or take.… `$protobufReplacements` vs. `$protobufReplacementsPath`

It builds just fine and I am tempted to correct some of the stuff I found in nixpkgs that I'm not sure how it ever worked.
Specifically [the akkoma override howto](https://github.com/NixOS/nixpkgs/blob/1a11438b83b5694ed1a4e2b950ed7c111f6fe1cf/nixos/modules/services/web-apps/akkoma.md?plain=1#L194) and the random derivation I opened yesterday to double check my syntax.

Resolving this.
