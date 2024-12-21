From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldbPlugins: drop llvm/clang rebuild
Date: Sat, 21 Dec 2024 10:56:03 +0000
Message-ID: <366401.c2558082822@nixpkgs.nixlore.dev>
In-Reply-To: <366401@nixpkgs.nixlore.dev>
References: <366401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366401#issuecomment-2558082822
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source changes look reasonable. Tried to reproduce, but not seeing the intended effect? I'm on x86_64-linux but passing `--system aarch64-darwin` to `nix-instantiate`.

```
$  gh pr checkout paparodeo:lldbPlugins-no-llvm-rebuild
Previous HEAD position was 087408a40744 couchdb3: 3.4.1 -> 3.4.2 (#361961)
Switched to branch 'lldbPlugins-no-llvm-rebuild'

$ nix-store --query -R $(nix-instantiate --system aarch64-darwin -A llvmPackages_19) | wc -l
2189

$ git checkout HEAD~1
HEAD is now at 087408a40744 couchdb3: 3.4.1 -> 3.4.2 (#361961)

$ nix-store --query -R $(nix-instantiate --system aarch64-darwin -A llvmPackages_19) | wc -l
2189
```

(i.e. derivation closure size is the same before and after the change)
