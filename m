From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Wed, 17 Dec 2025 16:41:58 +0000
Message-ID: <408414.c3666205184@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-3666205184
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the updater after a `nix-update tree-sitter` via `nix-shell maintainers/scripts/update.nix --argstr path tree-sitter-grammars --argstr keep-going true` and got this error (not blocking IMO) in between:
```
--- SHOWING ERROR LOG FOR tree-sitter-http-3.0.0 ----------------------

Traceback (most recent call last):
  File "/nix/store/07ml9dll5gwnd7pdcyfxscw26birmfrb-nix-update-1.13.1/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/07ml9dll5gwnd7pdcyfxscw26birmfrb-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/__init__.py", line 469, in main
    package = update(options)
  File "/nix/store/07ml9dll5gwnd7pdcyfxscw26birmfrb-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 209, in update
    update_hash = update_version(
        opts,
    ...<3 lines>...
        opts.version_regex,
    )
  File "/nix/store/07ml9dll5gwnd7pdcyfxscw26birmfrb-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 113, in update_version
    new_version = fetch_new_version(opts, package, version, preference, version_regex)
  File "/nix/store/07ml9dll5gwnd7pdcyfxscw26birmfrb-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 103, in fetch_new_version
    return fetch_latest_version(package.parsed_url, config)
  File "/nix/store/07ml9dll5gwnd7pdcyfxscw26birmfrb-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/version/__init__.py", line 196, in fetch_latest_version
    raise VersionError(
    ...<2 lines>...
    )
nix_update.errors.VersionError: No version matched the regex. The following versions were found:
v3.0
v2.0
v1.0
```
Also the README.md should migrate to the manual ideally oc/languages-frameworks/ to become more visible. This being said, both points are easy to address in followups so I would like to merge this first.
