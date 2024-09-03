From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkosi: 22 -> 24.3-unstable-2024-08-28
Date: Tue, 03 Sep 2024 15:07:10 +0000
Message-ID: <338962.rc1742238053@nixpkgs.nixlore.dev>
In-Reply-To: <338962.patch.67e42aa05398@nixpkgs.nixlore.dev>
References: <338962@nixpkgs.nixlore.dev> <338962.patch.67e42aa05398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338962#discussion_r1742238053
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -38,34 +40,51 @@ let
> [...]
> -    substituteInPlace mkosi/qemu.py \
> -      --replace-fail "usr/share/qemu/firmware" "${qemu}/share/qemu/firmware"
> +  patches =
> +    [
> +      (replaceVars ./0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch {
> +        UKIFY = "${systemdForMkosi}/lib/systemd/ukify";
> +        PYTHON_PEFILE = "${python3pefile}/bin/python3.12";
> +        MKOSI_SANDBOX = "~MKOSI_SANDBOX~"; # to satisfy replaceVars, will be replaced in postPatch

This is a funny trick, kind of a hack, but it absolutely works. I was thinking of introducing a variant of `replaceVars` (maybe `replaceVars.withoutCheck`) that skipped the check phase so these hacks wouldn't be necessary.

If `buildPythonApplication` supported `finalAttrs`, would this be `"${finalAttrs.finalPackage.outPath}/bin/mkosi-sandbox"`?
