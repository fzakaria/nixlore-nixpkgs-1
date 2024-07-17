From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] Packages too important to be orphaned
Date: Wed, 17 Jul 2024 01:24:52 +0000
Message-ID: <327779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327779
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As the issue says, there are too many packages in Nixpkgs that are being maintained by no one [*] and are too important, in the sense that nothing can be done without them.
Things like GNU Make, some networking libraries etc.

[*] "no one" here has two more or less equivalent meanings: 
- "absolutely no one", an empty maintainers list; and
- no active maintainer - there are maintainers but all were retired

Related Links:

https://github.com/NixOS/rfcs/pull/180
https://github.com/NixOS/rfcs/pull/127

https://github.com/NixOS/nixpkgs/issues/290642

### Steps to reproduce

1. Some magic command to seek for empty maintainers list:

```shell
$> grep -rP "maintainers\s*=\s*(with\s*(lib.)?maintainers;)?\s*\[\s*\]\s*;" $(pwd)
```
(thanks Sigmanificient)

```shell
$> nix-env \
--extra-experimental-features no-url-literals \
--option system x86_64-linux \
-f ./. -qaP \
--json \
--meta \
 --show-trace \
--no-allow-import-from-derivation | \
jq 'to_entries[] | select(.value.meta.maintainers == []) | .key' -r
```

(thanks pbsds)

2. Sort the results by seriousness
3. Redo 1 including silently-retired maintainers


## Technical Details

Please cite this issue (`#327779`) when you bump such cases.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327779
