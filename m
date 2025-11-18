From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkcs11-dnie: init at 1.6.8-1
Date: Tue, 18 Nov 2025 22:01:59 +0000
Message-ID: <405382.rc2539758356@nixpkgs.nixlore.dev>
In-Reply-To: <405382.patch.67607e1264f3@nixpkgs.nixlore.dev>
References: <405382@nixpkgs.nixlore.dev> <405382.patch.67607e1264f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405382#discussion_r2539758356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpkcs11-dnie/package.nix b/pkgs/by-name/li/libpkcs11-dnie/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    mkdir -p $out/share
> +    cp -r ./usr/share/* $out/share
> +
> +    # Changing library targets and search paths
> +    patchelf --set-rpath ${pcsclite.lib}/lib:${stdenv.cc.cc.lib}/lib $out/lib/libpkcs11-dnie-cryptopp.so.0.0.0
> +    patchelf --set-rpath ${pcsclite.lib}/lib $out/lib/libpkcs11-dnie-asn1.so.0.0.0
> +    patchelf --set-rpath ${pcsclite.lib}/lib $out/lib/libpkcs11-dnie-asn1skeletons.so.0.0.0
> +    patchelf --set-rpath ${pcsclite.lib}/lib:${stdenv.cc.cc.lib}/lib:${libassuan_2_5_7}/lib:${libgpg-error}/lib:$out/lib $out/lib/libpkcs11-dnie.so

Maybe we should just use autopatchelfHook
