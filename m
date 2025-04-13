From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Sun, 13 Apr 2025 22:23:26 +0000
Message-ID: <389737.rc2041225861@nixpkgs.nixlore.dev>
In-Reply-To: <389737.rc2041202979@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev> <389737.rc2041202979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#discussion_r2041225861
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

Oh, I somehow remember trying to avoid passing multiple files and instead using stdin for *yq-go* because – compared to *jq* – it seems to have a more permissive way of providing arguments and I wanted to avoid it being "smart", but since I didn't get around the `-` anyway I'll use *passAsFile*, no problem.
