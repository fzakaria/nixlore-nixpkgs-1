From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Fri, 05 Jul 2024 15:06:32 +0000
Message-ID: <262124.c2211038900@nixpkgs.nixlore.dev>
In-Reply-To: <262124@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#issuecomment-2211038900
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ofborg-eval is still broken in staging (well, at least it was when I’ve started rebuilding this PR). Manual build succeeds.

---

Manual `nix build --L -f . nodejs_18 nodejs_20 nodejs_22` succeeds on aarch64-darwin.

---
```
nixpkgs-review pr \
  --checkout commit \
  --package nodejs_18 \
  --package nodejs_20 \
  --package nodejs_22 \
  262124
```
Result of `nixpkgs-review pr 262124` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- nodejs_18
- nodejs_18.libv8 (nodejs_18.libv8.libv8)
- nodejs_20
- nodejs_20.libv8 (nodejs_20.libv8.libv8)
- nodejs_22
- nodejs_22.libv8 (nodejs_22.libv8.libv8)

Result of `nixpkgs-review pr 262124` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- nodejs_18
- nodejs_18.libv8 (nodejs_18.libv8.libv8)
- nodejs_20
- nodejs_20.libv8 (nodejs_20.libv8.libv8)
- nodejs_22
- nodejs_22.libv8 (nodejs_22.libv8.libv8)
