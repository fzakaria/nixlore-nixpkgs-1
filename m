From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh got broken by Nix 2.25 or 2.26
Date: Tue, 22 Apr 2025 09:49:44 +0000
Message-ID: <400784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400784
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails like this:

```console
> ./maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh 
error: access to absolute path '/nix' is forbidden in restricted mode
```

This fixes the script:

```diff
-#! nix-shell -i bash -p coreutils jq nix -I nixpkgs=.
+#! nix-shell -i bash -p coreutils jq nixVersions.nix_2_24 -I nixpkgs=.
```

Unfortunately 2.25-2.27 have been removed, so they can't be tested easily.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400784
