From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: port catch-conflicts to importlib.metadata
Date: Fri, 27 Oct 2023 10:55:30 +0000
Message-ID: <262548.rc1374403117@nixpkgs.nixlore.dev>
In-Reply-To: <262548.rc1373361208@nixpkgs.nixlore.dev>
References: <262548@nixpkgs.nixlore.dev> <262548.rc1373361208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262548#discussion_r1374403117
X-GitHub-Login: FRidh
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

> Not quite sure why we allow these exceptions. Possibly because they were part of the previous bootstrap chain? In that case we could drop that condition entirely.

That's correct.
