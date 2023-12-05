From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nh: init at 3.4.12
Date: Tue, 05 Dec 2023 14:16:02 +0000
Message-ID: <272255.rc1415684880@nixpkgs.nixlore.dev>
In-Reply-To: <272255.patch.b62d471f62a2@nixpkgs.nixlore.dev>
References: <272255@nixpkgs.nixlore.dev> <272255.patch.b62d471f62a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272255#discussion_r1415684880
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +, nix-output-monitor
> +}:
> +
> +let
> +  propagatedBuildInputs = [ nvd ] ++ lib.optionals use-nom [ nix-output-monitor ];
> +in
> +rustPlatform.buildRustPackage {
> +  inherit propagatedBuildInputs;

I do not think that we actually need `propagatedBuildInputs`.

NH is a leaf package so where should the PBI be propagated to?

Also, even if we were writing and packaging yet another wrapper for NH, or other kind of software that somehow uses NH, then there is no reason to "leak" `nvd` and `nom` to that "wrapper".

Even without the `propagatedBuildInputs` or any other kind of `*Inputs` listing thse dependencies, `nh` should find them because of the wrapper created in the `postFixup`.
