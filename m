From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.bodymiscale: init at 2024.6.0
Date: Wed, 25 Sep 2024 11:18:12 +0000
Message-ID: <341368.rc1775042251@nixpkgs.nixlore.dev>
In-Reply-To: <341368.rc1756719116@nixpkgs.nixlore.dev>
References: <341368@nixpkgs.nixlore.dev> <341368.rc1756719116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341368#discussion_r1775042251
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/bodymiscale/default.nix b/pkgs/servers/home-assistant/custom-components/bodymiscale/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildHomeAssistantComponent,
> +  fetchFromGitHub,
> +
> +  cachetools,
> +}:
> +
> +let
> +  cachetools' = cachetools.overrideAttrs (oldAttrs: rec {

Strong preference for `pythonRelaxDeps`, since overriding of packages cannot easily be done for just this one package in the complete home-assistant context.
