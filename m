From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrangler: build failed on aarch64 darwin
Date: Mon, 07 Jul 2025 04:24:14 +0000
Message-ID: <423082.c3043434889@nixpkgs.nixlore.dev>
In-Reply-To: <423082@nixpkgs.nixlore.dev>
References: <423082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423082#issuecomment-3043434889
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched back to nix from lix and had many other modifications to my flake based nix-darwin config including updating the commit of nixpkgs.
Now `nix-shell -p wrangler` does not have the checksum mismatch
I am currently on:
```

    "nixpkgs": {
      "locked": {
        "lastModified": 1751786137,
        "narHash": "sha256-lIlUKVGCGsh0Q2EA7/6xRtKUZjaQ/ur8uUyY+MynHXQ=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "ceb24d94c6feaa4e8737a8e2bd3cf71c3a7eaaa0",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/5wwcxa1hzxjvlliial4divr8wxmq1w97-nixpkgs/nixpkgs`
```
I previously run commands that might affect nix store 
`sudo nix store optimise` and `sudo applesauce compress --verify -l 9 /nix` applesauce is installed with homebrew Dr-Emann/homebrew-tap/applesauce https://github.com/dr-emann/applesauce
