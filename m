From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sun, 14 Jan 2024 06:59:08 +0000
Message-ID: <276050.rc1451668992@nixpkgs.nixlore.dev>
In-Reply-To: <276050.rc1451649030@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.rc1451649030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451668992
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
> @@ -0,0 +1,340 @@
> [...]
> +    code = load_code(
> +        "get-pubspec-lock.nix",
> +        flutter_compact_version=flutter_compact_version,
> +        flutter_src=flutter_src)
> +
> +    stderr = nix_build_to_fail(code)
> +
> +    pattern = re.compile(r"For full logs, run '+(.+?)'\.\n")

> You need to call `nix log <derivation's .drv file>. Which I don't know of another way to get aside from getting it from the user messages.

`nix-instantiate` should do it - instead of `nix-build`, use `nix-instantiate`, grab the `.drv` path, build it with `nix-store --realise`, and check the logs with `nix log`.

> Does this comment for a stable api also apply to the got: <hash> messages this script is parsing? Since I don't know of another way of getting it and it's what other update script/tools also do.

I suppose it does, but I don't know any other way either.

> Not sure if these are good reasons, but if we can get pubspec.lock from the tarball I think that is the preferable way.. What do you think?

The tarball is more of a last resort as it has the potential to download quite a lot.

I'm thinking, when you use a blank hash and it spits out the real one, it still keeps that output in the store, right? Because when you rebuild with the right hash it's instant. So I wonder if we can make the FOD output the `pubspec.lock`. and use the hash from the error message to obtain the true output path. Then we can just copy the `pubspec.lock` from there.
