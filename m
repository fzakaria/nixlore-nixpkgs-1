From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub: use passthru instead of // to support overrideAttrs
Date: Thu, 02 Jan 2025 23:14:45 +0000
Message-ID: <370418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370418
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Currently `fetchFromGitHub` works like this:
```nix
{ ... }:
let
  ...
  
  fetcherArgs = (if useFetchGit
    then {
      inherit tag rev deepClone fetchSubmodules sparseCheckout fetchLFS; url = gitRepoUrl;
    } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
    else {
      url = "${baseUrl}/archive/${revWithTag}.tar.gz";


      passthru = {
        inherit gitRepoUrl;
      };
    }
  ) // privateAttrs // passthruAttrs // { inherit name; };
in


fetcher fetcherArgs // { meta = newMeta; inherit owner repo tag; rev = revWithTag; }
```
(see the entire file: https://github.com/NixOS/nixpkgs/blob/edb546d0e3884c526dab475224136637cae3f36f/pkgs/build-support/fetchgithub/default.nix#L64C1-L78C85)

unfortunately, the last line is messing up the `overrideAttrs` interface: because `//` is used on the derivation itself `overrideAttrs` doesn't know about their existance and thus deletes them if we try to `.overrideAttrs` the result of `fetchFromGitHub`.

## Possible solution

`passthru` is a method for achieving the same thing, aka. appending extra information onto a derivation, but from the inside. It's also supported by `overrideAttrs`.

If we did
```nix
passthru = {
  inherit gitRepoUrl owner repo tag;
  meta = newMeta;
  rev = revWithTag;
};
```
it would be much better, however `fetchgit` currently doesn't support passing `passthru`, so we'd also need to change that.
(Though, `meta` should probably not be part of `passthru` if we did this)

## Note

I know there's a `.override` interface over `fetchFromGitHub`, however that's not "generic" enough. `.overrideAttrs` should work with any kind of fetcher.
It would be amazing if we could be able to do something like this and not have to worry about implementation details of the src FOD.

Example:
```nix
some-package.overrideAttrs (prevAttrs: {
  version = "2.0";
  src = prevAttrs.src.overrideAttrs { outputHash = "new-hash"; };
})
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370418
