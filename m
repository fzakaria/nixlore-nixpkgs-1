From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lixPackageSets.lix_2_92`: init
Date: Sat, 05 Apr 2025 01:11:26 +0000
Message-ID: <393444.rc2029622175@nixpkgs.nixlore.dev>
In-Reply-To: <393444.patch.3029bd758b4f@nixpkgs.nixlore.dev>
References: <393444@nixpkgs.nixlore.dev> <393444.patch.3029bd758b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393444#discussion_r2029622175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -137,7 +153,39 @@ lib.makeExtensible (self: {
> [...]
> +
> +    nix-eval-jobs-args = rec {
> +      version = "2.92.0";
> +      src = fetchgit {
> +        url = "https://git.lix.systems/lix-project/nix-eval-jobs.git";
> +        rev = version;
> +        hash = "sha256-tPr61X9v/OMVt7VXOs1RRStciwN8gDGxEKx+h0/Fg48=";
> +      };

This could use fetchFromGitea which is compatible with Forgejo. See https://github.com/NixOS/nixpkgs/blob/250b695f41e0e2f5afbf15c6b12480de1fe0001b/pkgs/applications/audio/listenbrainz-mpd/default.nix#L21-L27 as an example.
