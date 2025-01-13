From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Mon, 13 Jan 2025 20:14:51 +0000
Message-ID: <321484.rc1913755239@nixpkgs.nixlore.dev>
In-Reply-To: <321484.rc1912393069@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev> <321484.rc1912393069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1913755239
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -43,17 +43,19 @@ let
> [...]
> +        if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
> +          echo "Error: Private fetchFromGitHub requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
> +          exit 1
> +        fi
> +        cat > netrc <<EOF
> +        machine ${machineName}
> +                login ''$${varBase}USERNAME
> +                password ''$${varBase}PASSWORD

I'd rather not: that change would break existing configurations, as `...PASSWORD` has been the variable name for the access token for a long time. And it's still accurate from a protocol perspective: the value gets put in the password part of the HTTP request. The blog post is just that GitHub no longer accepts a GitHub password in the password field.
