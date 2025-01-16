From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Thu, 16 Jan 2025 18:27:46 +0000
Message-ID: <321484.rc1919008614@nixpkgs.nixlore.dev>
In-Reply-To: <321484.rc1917260379@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev> <321484.rc1917260379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1919008614
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -43,17 +43,19 @@ let
> [...]
> -      EOF
> -    '';
> +    netrcPhase =
> +      let machineName = if githubBase == "github.com" then "api.github.com" else githubBase;
> +      in ''
> +        if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
> +          echo "Error: Private fetchFromGitHub requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
> +          exit 1

I'm fine with a future docs PR. Tag me in it.
