From: "PigeonF" <PigeonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] committed: init at 1.0.20
Date: Mon, 06 May 2024 11:16:29 +0000
Message-ID: <305037.rc1590872966@nixpkgs.nixlore.dev>
In-Reply-To: <305037.rc1590861232@nixpkgs.nixlore.dev>
References: <305037@nixpkgs.nixlore.dev> <305037.rc1590861232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305037#discussion_r1590872966
X-GitHub-Login: PigeonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +  cargoHash = "sha256-AmAEGVWq6KxLtiHDGIFVcoP1Wck8z+P9mnDy0SSSJNM=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = committed; };
> +    updateScript = nix-update-script { };

I am not sure if this is required or not. I looked through some other packages in `pkgs/by-name` to see if I was missing anything in the package definition, and saw that some packages set this. To be on the safe side I set this as well after testing that the update script works with the package definition locally.

Is there a recommended practice regarding `passthru.updateScript`? It is mentioned in the [stdenv docs](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#passthruupdatescript-var-passthru-updatescript), but I have no preference either way.
