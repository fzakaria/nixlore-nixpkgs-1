From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Sat, 02 Dec 2023 17:17:01 +0000
Message-ID: <271586.rc1412841354@nixpkgs.nixlore.dev>
In-Reply-To: <271586.rc1412833153@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev> <271586.rc1412833153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#discussion_r1412841354
X-GitHub-Login: SuperSandro2000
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

You got exactly what I wanted to say, no need to write romans. :)

We could print something like 

```
Please try to use pythonRelaxDepsHook to release the version constraints if the library allows it and tests continue to pass.
If the hook does not work for some reason, please try to fall back to manually patching in postPatch.
```
