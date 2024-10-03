From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:58:48 +0000
Message-ID: <346043.rc1786887152@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786182268@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786182268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786887152
X-GitHub-Login: reckenrode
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

I tried other patterns, but they made maintainability worse. What would be good for evaluation performance is figuring out why the SDK is reevaluated hundreds of times instead of far fewer than that.
