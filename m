From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Thu, 16 Jan 2025 10:48:16 +0000
Message-ID: <321484.rc1918237272@nixpkgs.nixlore.dev>
In-Reply-To: <321484.rc1917260379@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev> <321484.rc1917260379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1918237272
X-GitHub-Login: me-and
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

I expect it could be usefully added to the `fetchFromGitHub` documentation below. I'm unlikely to manage writing an update myself there until the weekend at the earliest.

https://github.com/NixOS/nixpkgs/blob/1bda1e50be0d0ae1ecd4f4b707c680bc3ec6c22b/doc/build-helpers/fetchers.chapter.md?plain=1#L837-L843
