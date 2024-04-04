From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hydrogram: init at 0.1.4
Date: Thu, 04 Apr 2024 08:58:00 +0000
Message-ID: <299966.rc1551272512@nixpkgs.nixlore.dev>
In-Reply-To: <299966.patch.5bd3eeba769d@nixpkgs.nixlore.dev>
References: <299966@nixpkgs.nixlore.dev> <299966.patch.5bd3eeba769d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299966#discussion_r1551272512
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrogram/default.nix b/pkgs/development/python-modules/hydrogram/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "hydrogram";
> +    repo = "hydrogram";
> +    rev = "v${version}";

Helps to avoid branch/tag confusion.

```suggestion
    rev = "refs/tags/v${version}";
```
