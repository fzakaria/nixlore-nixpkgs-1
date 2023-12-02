From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Sat, 02 Dec 2023 17:19:59 +0000
Message-ID: <271586.rc1412841706@nixpkgs.nixlore.dev>
In-Reply-To: <271586.rc1412833153@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev> <271586.rc1412833153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#discussion_r1412841706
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

> You got exactly what I wanted to say, no need to write romans. :)

It took me more than a minute to grok though, and that happens more often than you think.
