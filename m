From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Thu, 03 Jul 2025 16:30:43 +0000
Message-ID: <406638.rc2183218662@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2183200479@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2183200479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2183218662
X-GitHub-Login: SigmaSquadron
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

It was like that once, but we ended up changing it back to the short flags for legibility reasons.
