From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] peertube: startup script: exec into nodejs
Date: Tue, 29 Oct 2024 01:57:47 +0000
Message-ID: <352005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352005
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there is no big deal in this PR, just a little bit of cleaning for peertube's startup script.
Thanks for this NixOS module which saved me lots of time!

1. Removed the `#!/bin/sh` shebang at the beginning, because `systemd.services.<name>.script` already adds a `#!/nix/store/.../bin/bash` shebang.

Previously:
```bash
#!/nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash
set -e
#!/bin/sh
umask 077
...
```
2. Exec into nodejs, so that the startup script is no longer running but replaces itself by nodejs.
This way, only one processus is running inside peertube.service.

ping maintainers: @immae @Izorkin @stevenroose

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352005
base-commit: e727b10cc0bff1fbe9bd08ffecf8447e8e96c5f7
