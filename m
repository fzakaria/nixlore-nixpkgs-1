From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecc: fails to compile test file
Date: Mon, 10 Mar 2025 16:43:36 +0000
Message-ID: <388518.c2711208002@nixpkgs.nixlore.dev>
In-Reply-To: <388518@nixpkgs.nixlore.dev>
References: <388518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388518#issuecomment-2711208002
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`flake.nix`:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = {nixpkgs, ...}: let
    pkgs = import nixpkgs {
      system = "x86_64-linux";
    };
  in {
    devShells.${pkgs.system}.default = pkgs.mkShell {};
  };
}
```
`flake.lock`:
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1741246872,
        "narHash": "sha256-Q6pMP4a9ed636qilcYX8XUguvKl/0/LGXhHcRI91p0U=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "10069ef4cf863633f57238f179a0297de84bd8d3",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
if I enter the `nix develop`, it fails to compile test file as described above. When I leave the `nix develop`, everything works.

I used the `nix run 'nixpkgs#ecc'` in both cases.

`nix build 'nixpkgs#ecc'` produces the same output `/nix/store/8fvhhnwk5384ql86hgihn2zbbmqjhqri-ecc-1.0.27`

so, the only difference is in the env. (which nix binaries probably shouldn't depend on)

[ok.env.txt](https://github.com/user-attachments/files/19166850/ok.env.txt)
[err.env.txt](https://github.com/user-attachments/files/19166851/err.env.txt)
