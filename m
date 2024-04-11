From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit with deepClone cannot checkout tags
Date: Thu, 11 Apr 2024 10:53:48 +0000
Message-ID: <303326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303326
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If your `rev` is a tag and `deepClone = true`, `fetchgit` fails with `Unrecognized git object type: tag`

### Steps To Reproduce

```
$ cat flake.nix 
{
  outputs = { nixpkgs, ... }: {
    packages.x86_64-linux = let inherit (nixpkgs.legacyPackages.x86_64-linux) fetchgit; in {
      good = fetchgit {
        url = "https://github.com/blinksh/mosh-server";
        rev = "53d743afacd34a194ef552a273e70d2e3f28a5db";
        hash = "sha256-2b3nHyfbCmNWvESS8zhdTlY+PDrdn/7FytWlXqiiRaY=";
        deepClone = true;
      };

      bad = fetchgit {
        url = "https://github.com/blinksh/mosh-server";
        rev = "mosh-1.4.0+blink-17.3.0";
        hash = "sha256-2b3nHyfbCmNWvESS8zhdTlY+PDrdn/7FytWlXqiiRaY=";
        deepClone = true;
      };
    };
  };
}
$ nix build .#good --no-link --print-out-paths
/nix/store/ks9cmwx8nja4fgb5b6i35i4ykwq0fb6s-mosh-server-53d743a
$ nix build .#bad --print-build-logs
mosh-server> exporting https://github.com/blinksh/mosh-server (rev mosh-1.4.0+blink-17.3.0) into /nix/store/kf7r7kal4pb6myws3d7d300cm5g4py6w-mosh-server
mosh-server> Initialized empty Git repository in /nix/store/kf7r7kal4pb6myws3d7d300cm5g4py6w-mosh-server/.git/
mosh-server> remote: Enumerating objects: 8910, done.
mosh-server> remote: Counting objects: 100% (2054/2054), done.
mosh-server> remote: Compressing objects: 100% (214/214), done.
mosh-server> remote: Total 8910 (delta 1940), reused 1849 (delta 1839), pack-reused 6856
mosh-server> Receiving objects: 100% (8910/8910), 2.74 MiB | 9.33 MiB/s, done.
mosh-server> Resolving deltas: 100% (5704/5704), done.
mosh-server> From https://github.com/blinksh/mosh-server
mosh-server>  * [new branch]      clang-formatting-traces -> origin/clang-formatting-traces
mosh-server>  * [new branch]      dim-and-strikethrough   -> origin/dim-and-strikethrough
mosh-server>  * [new branch]      master                  -> origin/master
mosh-server>  * [new branch]      mosh+blink              -> origin/mosh+blink
mosh-server>  * [new branch]      undercurl-underline     -> origin/undercurl-underline
mosh-server>  * [new branch]      unset-ssh-tty           -> origin/unset-ssh-tty
mosh-server>  * [new tag]         mosh-1.4.0              -> mosh-1.4.0
mosh-server>  * [new tag]         mosh-1.4.0+blink-17.3.0 -> mosh-1.4.0+blink-17.3.0
mosh-server> Unrecognized git object type: tag
mosh-server> Unable to checkout refs/tags/mosh-1.4.0+blink-17.3.0 from https://github.com/blinksh/mosh-server.
error: builder for '/nix/store/b7v24q5qmn9mjlmvjw2cg9s1mwi4lgad-mosh-server.drv' failed with exit code 1;
       last 10 log lines:
       >  * [new branch]      clang-formatting-traces -> origin/clang-formatting-traces
       >  * [new branch]      dim-and-strikethrough   -> origin/dim-and-strikethrough
       >  * [new branch]      master                  -> origin/master
       >  * [new branch]      mosh+blink              -> origin/mosh+blink
       >  * [new branch]      undercurl-underline     -> origin/undercurl-underline
       >  * [new branch]      unset-ssh-tty           -> origin/unset-ssh-tty
       >  * [new tag]         mosh-1.4.0              -> mosh-1.4.0
       >  * [new tag]         mosh-1.4.0+blink-17.3.0 -> mosh-1.4.0+blink-17.3.0
       > Unrecognized git object type: tag
       > Unable to checkout refs/tags/mosh-1.4.0+blink-17.3.0 from https://github.com/blinksh/mosh-server.
       For full logs, run 'nix log /nix/store/b7v24q5qmn9mjlmvjw2cg9s1mwi4lgad-mosh-server.drv'.
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303326
