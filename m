From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 22:02:19 +0000
Message-ID: <342138.rc1912546172@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.3c04dffb094b@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.3c04dffb094b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912546172
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
> @@ -0,0 +1,120 @@
> +import ../make-test-python.nix (
> +  { lib, pkgs, ... }:
> +  let
> +    genNodeId =
> +      name:
> +      pkgs.runCommand "syncthing-test-certs-${name}" { } ''
> +        mkdir -p $out
> +        ${pkgs.syncthing}/bin/syncthing generate --config=$out

Seems a bit odd to me for us to be doing something non-deterministic here (I imagine that `syncthing generate` rolls dice under the hood).

That said, I don't know if this concretely is a problem. Just couldn't help but comment and wonder.
