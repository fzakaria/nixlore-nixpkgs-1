From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 10:56:52 +0000
Message-ID: <336983.rc1741856366@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1741856366
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,239 @@
> [...]
> +      # We override the build of the image by extending it with code to replace the placeholder with the real root hash.
> +      # This way, we can build the image first and then set the root hash afterwards in a single derivation.
> +      buildOverride = oldAttrs: {
> +        nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.jq ];
> +        postInstall = ''
> +          # Replace the placeholder with the real root hash.
> +          realRoothash=$(${pkgs.jq}/bin/jq -r "[.[] | select(.roothash != null)] | .[0].roothash" $out/repart-output.json)
> +          sed -i "0,/${roothashPlaceholder}/ s/${roothashPlaceholder}/$realRoothash/" $out/${oldAttrs.pname}_${oldAttrs.version}.raw

How I've done this in the past is call repart twice. Once with `--defer-partition`.

And then have the `uki` derivation depend on the `repartPre` derivation. But it's a bit tricky to pull off. As to make sure the first derivation also has no references to the ESP in the nix code to avoid infinite recursion. But I think it's doable with some nix-foo

```
# repartPre.drv
systemd-repart --json --defer-partition esp $out/image.raw | tee $out/repart-output.json

# uki.drv (depends on repartPre.drv)
roothash=$(jq -r '.[]|select(.type=="root-${linuxArch}") | .roothash' ${repartPre}/repart-output.json)
ukify --cmdline roothash=$roothash  $out/Image.efi

# repartFinall.drv (depends on uki)
systemd-repart --json $out/image.raw

```
