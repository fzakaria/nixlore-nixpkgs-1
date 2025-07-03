From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Thu, 03 Jul 2025 16:42:46 +0000
Message-ID: <406638.rc2183241361@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2183200479@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2183200479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2183241361
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -41,6 +150,263 @@ buildXenPackage.override { inherit python3Packages; } {
> [...]
> +        --replace-fail "/bin/mkdir" "${getExe' coreutils "mkdir"}"
> +    '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir --parents $out $out/share $boot
> +    cp -prvd dist/install/nix/store/*/* $out/

Yeah, I'm not fussed. Seeing `rm --recursive --force` instead of `rm -rf` then this combo made me laugh.
