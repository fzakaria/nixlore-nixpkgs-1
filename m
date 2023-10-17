From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-cursors: 2.0.3 -> 2.0.6; move to `pkgs/by-name` and fix `meta`
Date: Tue, 17 Oct 2023 06:30:45 +0000
Message-ID: <261532.c1765752862@nixpkgs.nixlore.dev>
In-Reply-To: <261532@nixpkgs.nixlore.dev>
References: <261532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261532#issuecomment-1765752862
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261532` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- bibata-cursors

---
The relevant part of the log:
```
[Fail] Error occurred while processing build.toml:
Traceback (most recent call last):
  File "/nix/store/9g36qw8gwn171bmv0g6h7shqnz33n3ca-python3.10-clickgen-2.1.9/lib/python3.10/site-packages/clickgen/scripts/ctgen.py", line 156, in process
    cfg = parse_config_file(file, **kwargs)
  File "/nix/store/9g36qw8gwn171bmv0g6h7shqnz33n3ca-python3.10-clickgen-2.1.9/lib/python3.10/site-packages/clickgen/configparser.py", line 190, in parse_config>
    config = parse_toml_file(fp, **kwargs)
  File "/nix/store/9g36qw8gwn171bmv0g6h7shqnz33n3ca-python3.10-clickgen-2.1.9/lib/python3.10/site-packages/clickgen/configparser.py", line 148, in parse_toml_f>
    cursors = parse_cursors_section(d, config, **kwargs)
  File "/nix/store/9g36qw8gwn171bmv0g6h7shqnz33n3ca-python3.10-clickgen-2.1.9/lib/python3.10/site-packages/clickgen/configparser.py", line 113, in parse_cursor>
    x11_blob = open_blob(blobs, hotspot, x11_sizes, x11_delay)
  File "/nix/store/9g36qw8gwn171bmv0g6h7shqnz33n3ca-python3.10-clickgen-2.1.9/lib/python3.10/site-packages/clickgen/parser/__init__.py", line 22, in open_blob
    return parser(blob, hotspot, sizes, delay)  # type: ignore
  File "/nix/store/9g36qw8gwn171bmv0g6h7shqnz33n3ca-python3.10-clickgen-2.1.9/lib/python3.10/site-packages/clickgen/parser/png.py", line 83, in __init__
    super().__init__(blobs[0])
IndexError: list index out of range
@nix { "action": "setPhase", "phase": "installPhase" }
installing
cp: missing destination file operand after '/nix/store/5yzbv3m1x78sh6c3pr5ldapd3bxnbhmf-bibata-cursors-2.0.4/share/icons/'
```
