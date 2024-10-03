From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:58:56 +0000
Message-ID: <346043.rc1786182268@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786182268
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/run-build-phase-hooks.nix b/pkgs/by-name/ap/apple-sdk/common/run-build-phase-hooks.nix
> @@ -0,0 +1,10 @@
> [...]
> +self: super:
> +{
> +  buildPhase = ''
> +    runHook preBuild
> +    ${super.buildPhase or ""}
> +    runHook postBuild
> +  '';
> +}

This feels a little overly clever – I wonder if it would be better to avoid all the string concatenation in the first place (might be better for eval perf?) and collect snippets in a list and then set `buildPhase` in one go? No strong opinion, though.
