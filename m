From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Wed, 15 Jan 2025 22:08:33 +0000
Message-ID: <321484.rc1917398550@nixpkgs.nixlore.dev>
In-Reply-To: <321484.rc1917258763@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev> <321484.rc1917258763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1917398550
X-GitHub-Login: me-and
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

I think this is probably a bit clearer, yes! I'm not going to be able to make the change and update the PR until tomorrow, but I *think* you should be able to make the change yourself before merging if you want to get it done before then.
