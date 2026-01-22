From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.*: move low hanging fruit packages to by-name structure
Date: Thu, 22 Jan 2026 04:26:42 +0000
Message-ID: <482538.patch.63a6c285b279@nixpkgs.nixlore.dev>
In-Reply-To: <482538@nixpkgs.nixlore.dev>
References: <482538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482538/commits/63a6c285b27910e0cf758fdfe59007b05bdd4b56
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done with the following script:
```fish
sd -A '^  ([a-z0-9-_]* =)\n    (callPackage ./non-by-name/[a-z0-9-_]*)\n      \{ \};' '  $1 $2 { };' manual-packages.nix

for line in (rg '^  [a-z0-9-]* = callPackage ./non-by-name/[a-z0-9-]* \{ \};$' manual-packages.nix)
    set name (echo $line | cut -d= -f1 | string trim)
    set shard (echo $name | string sub -e2)
    set dir (echo $line | cut -d" " -f 6)
    if not rg '\.\./' $dir && test (count (rg $dir'[ /]' manual-packages.nix)) -eq 1
        mkdir -p by-name/$shard
        mv $dir by-name/$shard/$name
        mv by-name/$shard/$name/{default,package}.nix
        sd -F $line "" manual-packages.nix
    end
end

nixfmt manual-packages.nix
```
---
[nixlore: this commit changes 20408 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/63a6c285b27910e0cf758fdfe59007b05bdd4b56.patch
