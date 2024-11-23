From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Sat, 23 Nov 2024 22:19:57 +0000
Message-ID: <326094.c2495671544@nixpkgs.nixlore.dev>
In-Reply-To: <326094@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#issuecomment-2495671544
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken a stab at this, it seems like the core issue is that the preamble is executed when it shouldn't be. I therefore propose this slightly altered preamble:
```nix
''
  import sys
  import site
  import functools
  _nix_wrapped = '"'$f'"'.split('"'/'"')
  _nix_direct = sys.argv[0] == '"'/'"'.join([*_nix_wrapped[:-1], '"'''"'.join(['"'.'"', _nix_wrapped[-1], '"'-wrapped'"']) ])
  sys.argv[0] = '"'$(readlink -f "$f")'"' if _nix_direct else sys.argv[0]
  functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo()) if _nix_direct else None
''
```

This prevents the execution of the preamble when it shouldn't execute, which means we don't need to edit the script at all.
