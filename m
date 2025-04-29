From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{exchange-calendars,pyluach}: init
Date: Tue, 29 Apr 2025 22:45:12 +0000
Message-ID: <387403.rc2067537106@nixpkgs.nixlore.dev>
In-Reply-To: <387403.patch.b52c9f78925d@nixpkgs.nixlore.dev>
References: <387403@nixpkgs.nixlore.dev> <387403.patch.b52c9f78925d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387403#discussion_r2067537106
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyluach/default.nix b/pkgs/development/python-modules/pyluach/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "2.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "simlist";
> +    repo = "pyluach";
> +    tag = "v${version}";
> +    hash = "sha256-1DmxZsqpRgYaGEiyan6peRwOgQcZ8uuB0nKvRafaCJs=";

This hash seems to be wrong, you'll need to update this. This can happen because you have the source with the hash that's currently here in your nix store, and nix doesn't download the source in that case.
