From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: port catch-conflicts to importlib.metadata
Date: Fri, 27 Oct 2023 09:57:36 +0000
Message-ID: <262548.rc1374344816@nixpkgs.nixlore.dev>
In-Reply-To: <262548.rc1373361208@nixpkgs.nixlore.dev>
References: <262548@nixpkgs.nixlore.dev> <262548.rc1373361208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262548#discussion_r1374344816
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/catch_conflicts/catch_conflicts.py b/pkgs/development/interpreters/python/catch_conflicts/catch_conflicts.py
> @@ -1,17 +1,24 @@
> [...]
> +
> +for path in sys.path:
> +    for dist_info in Path(path).glob("*.dist-info"):
> +        dist = PathDistribution(dist_info)
> +
> +        # some exceptions inside buildPythonPackage
> +        if dist.name in ("setuptools", "pip", "wheel"):
> +            continue

They are probably no longer needed.
I tried to build the lxml and did not see any of the errors mentioned in [the comment.](https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-157988574)
