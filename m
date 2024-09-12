From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.bodymiscale: init at 2024.6.0
Date: Thu, 12 Sep 2024 11:59:52 +0000
Message-ID: <341368.rc1756719116@nixpkgs.nixlore.dev>
In-Reply-To: <341368.patch.cde4148e078f@nixpkgs.nixlore.dev>
References: <341368@nixpkgs.nixlore.dev> <341368.patch.cde4148e078f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341368#discussion_r1756719116
X-GitHub-Login: justinas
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

nixpkgs has 5.3.2, manifest has the strict constraint `cachetools==5.3.0`. Dunno if we prefer to override the package here, or patch the manifest?
