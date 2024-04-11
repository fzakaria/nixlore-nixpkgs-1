From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "Unwrap python scripts when building an environment"
Date: Thu, 11 Apr 2024 12:36:11 +0000
Message-ID: <302385.c2049599760@nixpkgs.nixlore.dev>
In-Reply-To: <302385@nixpkgs.nixlore.dev>
References: <302385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302385#issuecomment-2049599760
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since no one opposed reverting this with an alternative in the last 4 days, I think we should just merge this to fix wrapped applications.

Hi, I am not 100% sure about the xonsh issue, but I think that in the django/pretalx case, the issue is caused by the fact that `.pretalx-manage-wrapped` doesn't include a `# -*- coding: utf-8 -*-` line for some reason.

As quick fix, we can do something like:

```sh
sed \
    -e '/^#!\/nix\/store\//d' \
    -e '/^import sys;import site;import functools;sys\.argv\[0\] = /d' \
    ".$prg-wrapped" >> "$out/bin/$prg"
```
instead of
```sh
sed -e '1d' -e '3d' ".$prg-wrapped" >> "$out/bin/$prg"
```

This should be more robust to weird wrapper variations by only deleting the lines that start with `#!/nix/store/` and `import sys;import site;import functools;sys.argv[0] = ` instead of blindly expecting them to be the first and third line.

Of course, a more "proper" solution would probably be to avoid wrapping and unwrapping these scripts in the first place, but I am unsure about how that should be done. @cwp, I think, you mentioned in the original PR that you had an idea about that?
