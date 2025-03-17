From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maple-mono: 6.4 -> 7.0
Date: Mon, 17 Mar 2025 19:13:19 +0000
Message-ID: <390400.rc1999455399@nixpkgs.nixlore.dev>
In-Reply-To: <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
References: <390400@nixpkgs.nixlore.dev> <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390400#discussion_r1999455399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/maple-font/update.py b/pkgs/data/fonts/maple-font/update.py
> @@ -0,0 +1,55 @@
> [...]
> +def process_github_release(url):
> +    parsed = urlparse(url)
> +    path_parts = parsed.path.strip('/').split('/')
> +    if len(path_parts) < 5 or parsed.netloc != 'github.com':
> +        raise ValueError("Invalid GitHub release URL format")
> +    owner, repo, _, _, tag = path_parts[:5]
> +    api_url = f"https://api.github.com/repos/{owner}/{repo}/releases/tags/{tag}"
> +    response = requests.get(api_url, headers={"Accept": "application/vnd.github.v3+json"})

This should optionally take a GitHub token to not run into the API rate limit
