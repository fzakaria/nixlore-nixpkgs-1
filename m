From: "PigeonF" <PigeonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.fileset.gitTracked` does not work with `--store`
Date: Thu, 25 Jan 2024 20:26:17 +0000
Message-ID: <283843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283843
X-GitHub-Login: PigeonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `lib.fileset.gitTracked` in combination with `--store`, the build fails with `lib.fileset.gitTracked: Expected the argument (/tmp/nix-store/nix/store/8a5a320f0h66jh066qabxkm67msvbcql-source) to point to a local working tree of a Git repository, but it's not.`

### Steps To Reproduce

1. Create a new git repository
2. Add the following `flake.nix`

    ```nix
    {
      inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/release-23.11";
      };
    
      outputs = {nixpkgs, ...}: {
        packages.x86_64-linux.default = let
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          fs = pkgs.lib.fileset;
        in
          pkgs.stdenvNoCC.mkDerivation {
            name = "gitTrackedBug";
    
            src = fs.toSource {
              root = ./.;
              fileset = fs.gitTracked ./.;
            };
    
            buildPhase = "touch $out";
          };
      };
    }
    ```
3. Build with `nix build` (works as expected)
4. Build with `nix build --store /tmp/nix-store/` (this fails)

### Additional context

I'm pretty sure this is the same underlying issue as #269283. I think the issue is that the `hasStorePathPrefix` check fails when it should trigger in the `chroot`-ed nix store https://github.com/NixOS/nixpkgs/blob/4551ff176fbb4c7b1b2e35d0149ccc8bf0d9f5b5/lib/fileset/internal.nix#L913

`hasStorePathPrefix` has a note about usage with other filesystem roots, which seems relevant

https://github.com/NixOS/nixpkgs/blob/066ccb996b252de54bbfd04a42fd1486e2971a92/lib/path/default.nix#L398-L402

but I don't know enough about how the actual `--store` implemention works under the hood to comment further.

### Notify maintainers

@infinisil

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283843
