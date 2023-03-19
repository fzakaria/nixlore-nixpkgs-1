From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Store derivation src data in a json file
Date: Sun, 19 Mar 2023 10:12:03 +0000
Message-ID: <295033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295033
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

There are many different tools to generate updates for nixpkgs ([nixpkgs-update](https://github.com/ryantm/nixpkgs-update), update-source-version, custom script in `passthru.updateScript`, [nurl](https://github.com/nix-community/nurl), ... ) Many of this tools are scanning nix files, and doing string substitution, which is quite fragile.

**Goal**

To make it easier to consume and manipulate the `src` data, I propose to move the [fetchers](https://nixos.org/manual/nixpkgs/stable/#chap-pkgs-fetchers) data to a json file.  Moving from this:

```nix
{ stdenv }:
stdenv.mkDerivation {
  src = fetchFromGitHub {
    owner = "owner";
    repo = "repo";
    rev = "1.0";
    hash = "sha256-B3Yd4lxdwqfCnfmZdp+i/Mzwn/aEuZ0ovagDxuR6lxo=";
  }; 
}
```
to this: 

```nix
{ stdenv }:
stdenv.mkDerivation { 
  src = stdenv.srcFromJSON ./src.json;
}
```

```json
{
  "fetcher": "fetchFromGitHub",
  "fetcherArgs" : {
    "owner": "owner",
    "repo": "repo",
    "rev": "1.0",
    "hash": "sha256-B3Yd4lxdwqfCnfmZdp+i/Mzwn/aEuZ0ovagDxuR6lxo="
  }
}
```

Details about the implementation are up for discussion, the main idea is to store fetcher's data as data in a JSON file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295033
