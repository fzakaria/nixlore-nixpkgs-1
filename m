From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Sun, 13 Apr 2025 20:21:13 +0000
Message-ID: <389737.rc2041202979@nixpkgs.nixlore.dev>
In-Reply-To: <389737.patch.d8ec5abd54b2@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev> <389737.patch.d8ec5abd54b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#discussion_r2041202979
X-GitHub-Login: nrabulinski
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

I'd rather we used `passAsFile` here
