From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Sun, 13 Apr 2025 23:22:25 +0000
Message-ID: <389737.rc2041241564@nixpkgs.nixlore.dev>
In-Reply-To: <389737.rc2041202979@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev> <389737.rc2041202979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#discussion_r2041241564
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

Hmmm... I'm not sure why something like `yq eval-all --inplace '[ select(fileIndex == 0),select(fileIndex == 1) ] | .[0].directories += .[1] | .[0]' buf.work.yaml - < $protobufReplacements` wouldn't work? That should produce exactly the same result while not requiring the heredoc hack
