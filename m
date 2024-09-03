From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 12:23:34 +0000
Message-ID: <336983.rc1741967375@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1741856366@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1741856366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1741967375
X-GitHub-Login: msanft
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

I think we'd have to extend the repart module for that first. But yeah, it's kind of a pain-point right now.

It's definitely "cleaner" to do it with a deferred partition though.
