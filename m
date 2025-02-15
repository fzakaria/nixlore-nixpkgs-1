From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fwupd: 2.0.5 -> 2.0.6
Date: Sat, 15 Feb 2025 20:41:33 +0000
Message-ID: <382047.rc1957187781@nixpkgs.nixlore.dev>
In-Reply-To: <382047.patch.38a08f9a49ad@nixpkgs.nixlore.dev>
References: <382047@nixpkgs.nixlore.dev> <382047.patch.38a08f9a49ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382047#discussion_r1957187781
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
> @@ -158,6 +182,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    patchShebangs \
> +      contrib/generate-version-script.py \
> +      contrib/generate-man.py \
> +      po/test-deps
> +
> +    # in nixos test tries to chmod 0777 $out/share/installed-tests/fwupd/tests/redfish.conf
> +    sed -i "s/get_option('tests')/false/" plugins/redfish/meson.build
> +  '';

```suggestion
  ''
  # in nixos test tries to chmod 0777 $out/share/installed-tests/fwupd/tests/redfish.conf
  + ''
    substituteInPlace plugins/redfish/meson.build \
      --replace-fail "get_option('tests')" "false"
  '';
```
