From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Thu, 16 Jan 2025 08:22:59 +0000
Message-ID: <321484.rc1917937233@nixpkgs.nixlore.dev>
In-Reply-To: <321484.rc1917258763@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev> <321484.rc1917258763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1917937233
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -66,7 +68,22 @@ let
> [...]
> +          endpoint = "/repos/${owner}/${repo}/tarball/${revWithTag}";
> +        in
> +        if private
> +        then
> +          if githubBase == "github.com"
> +          then "https://api.github.com${endpoint}"
> +          else "https://${githubBase}/api/v3${endpoint}"
> +        else "${baseUrl}/archive/${revWithTag}.tar.gz";

I feel the scope could be a bit more neater, but it looks good.
