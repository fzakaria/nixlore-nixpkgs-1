From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix cross build
Date: Sun, 26 Jan 2025 21:26:50 +0000
Message-ID: <376982.r2574398795@nixpkgs.nixlore.dev>
In-Reply-To: <376982@nixpkgs.nixlore.dev>
References: <376982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376982#pullrequestreview-2574398795
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

python actually is a runtime dependency (might _also_ be a build-time dep, didn't check).

```sh
$ head -n1 $(nix-build -A pkgsCross.aarch64-multiplatform.seafile-server)/bin/seafile-admin
#!/usr/bin/env python
```
