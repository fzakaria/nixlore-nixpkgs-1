From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 30 Mar 2026 11:03:29 +0000
Message-ID: <379544.rc3009080334@nixpkgs.nixlore.dev>
In-Reply-To: <379544.patch.d351564da017@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev> <379544.patch.d351564da017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#discussion_r3009080334
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -140,22 +145,11 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace Source/Tools/FEXConfig/main.qml \
> -      --replace-fail "config: \"Thunk" "config: \"UnusedThunk" \
> -      --replace-fail "title: qsTr(\"Library forwarding:\")" "visible: false; title: qsTr(\"Library forwarding:\")"
> +    # Temporarily disable failing tests. TODO: investigate the root cause of these failures
> +    rm \
> +      unittests/ASM/Primary/Primary_63_2.asm \
> +      unittests/32Bit_ASM/Secondary/07_XX_04.asm \
> +      unittests/ASM/Secondary/07_XX_04.asm

Is this still needed? Newer versions of Fex have come out since this PR
