From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: fix eval outside unsupported platforms
Date: Fri, 14 Feb 2025 21:20:42 +0000
Message-ID: <382139.rc1956728884@nixpkgs.nixlore.dev>
In-Reply-To: <382139.rc1956725017@nixpkgs.nixlore.dev>
References: <382139@nixpkgs.nixlore.dev> <382139.rc1956725017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382139#discussion_r1956728884
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/package.nix b/pkgs/by-name/wi/widevine-cdm/package.nix
> @@ -1,3 +1,15 @@
> [...]
> +  targets = lib.listToAttrs (
> +    lib.map (name: lib.nameValuePair name (./. + "/${name}.nix")) [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ]
> +  );
> +in
> +callPackage (targets."${stdenv.hostPlatform.config}" or targets.x86_64-linux) { inherit stdenv; }

Yes, that was a typo
