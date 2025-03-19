From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #389509 to release 24.11
Date: Wed, 19 Mar 2025 03:56:02 +0000
Message-ID: <389756.c2735258216@nixpkgs.nixlore.dev>
In-Reply-To: <389756@nixpkgs.nixlore.dev>
References: <389756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389756#issuecomment-2735258216
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ImLynxie This seems to be causing issues in 24.11, as it removed plugin versions of IDEs that are still being used in 24.11. Namely, with:

```
pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-ultimate [ "go" "nixidea" "python" "rust" ]
```

I now get:

```
error: Jetbrains IDEs with build 243.24978.46 are not in nixpkgs. Try update_plugins.py with --with-build?
```

And, sure enough, all those plugins got their build `243.24978.46` removed in this PR. This is with nixpkgs pointing at `nixos-24.11` as of b6eaf97c6960d97350c584de1b6dcff03c9daf42, so including this PR.
