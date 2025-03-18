From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conduit: init at 0.9.3
Date: Tue, 18 Mar 2025 17:36:53 +0000
Message-ID: <390967.rc2001609633@nixpkgs.nixlore.dev>
In-Reply-To: <390967.rc2001524909@nixpkgs.nixlore.dev>
References: <390967@nixpkgs.nixlore.dev> <390967.rc2001524909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390967#discussion_r2001609633
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    make test
> +
> +    runHook postInstallCheck
> +  '';
> +  doInstallCheck = true;

> Did you try checkPhase? Otherwise we just take this

Yes, but I realized that `checkPhase` is not even a thing in `stdenv.mkDerivation`.
