From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Thu, 03 Jul 2025 16:23:11 +0000
Message-ID: <406638.rc2183200479@nixpkgs.nixlore.dev>
In-Reply-To: <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2183200479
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

I **think** this is:

```
cp --preserve=mode,ownership,timestamps,links --recursive --no-dereference --verbose
```
