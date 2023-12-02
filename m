From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Sat, 02 Dec 2023 16:52:26 +0000
Message-ID: <271586.rc1412838211@nixpkgs.nixlore.dev>
In-Reply-To: <271586.rc1412833153@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev> <271586.rc1412833153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#discussion_r1412838211
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-runtime-deps-check-hook.py b/pkgs/development/interpreters/python/hooks/python-runtime-deps-check-hook.py
> @@ -0,0 +1,97 @@
> [...]
> +
> +if __name__ == "__main__":
> +    args = argparser.parse_args()
> +
> +    metadata = get_metadata(args.wheel)
> +    tests = [test_requirement(requirement) for requirement in metadata.requires_dist]
> +
> +    if not all(tests):

Please take some time to make your review comments more legible.

I think you are asking for more actionable feedback to the user. I can do that, but `buildNpmPackage` offers these 3 hints, because the way to resolve things are much more unclear.

The only thing I would recommend is `pythonRelaxDepsHook`, if version constraints are too tight.
