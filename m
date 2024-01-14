From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sun, 14 Jan 2024 05:31:26 +0000
Message-ID: <276050.rc1451660476@nixpkgs.nixlore.dev>
In-Reply-To: <276050.rc1451649030@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.rc1451649030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451660476
X-GitHub-Login: FlafyDev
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

You need to call `nix log <derivation's .drv file>. Which I don't know of another way to get aside from getting it from the user messages.

Does this comment for a stable api also apply to the `got: <hash>` messages this script is parsing? Since I don't know of another way of getting it and it's what other update script/tools also do.

I've ended up using a derivation over calling pub locally because:
- Nothing will be written to the user's home folder in `~/.pub`
- I didn't want to have to copy and paste the entire flutter repository to somewhere local from nix store and deal with permissions

Not sure if these are good reasons, but if we can get `pubspec.lock` from the tarball I think that is the preferable way.. What do you think?
