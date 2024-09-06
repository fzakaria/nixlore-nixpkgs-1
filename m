From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aws-sam-cli v1.120
Date: Fri, 06 Sep 2024 06:26:23 +0000
Message-ID: <337137.c2333335284@nixpkgs.nixlore.dev>
In-Reply-To: <337137@nixpkgs.nixlore.dev>
References: <337137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337137#issuecomment-2333335284
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElrohirGT, I had the issue on my flake using nixpkgs master and a `nix flake update` resolved the issue yesterday.

Looking at your `flake.lock`:

```nix
    "nixpkgs": {
      "locked": {
        "lastModified": 1692808169,
        "narHash": "sha256-x9Opq06rIiwdwGeK2Ykj69dNc2IvUH1fY55Wm7atwrE=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "9201b5ff357e781bf014d0330d18555695df7ba8",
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

You are using `nixpkgs-unstable` and not `master`.
As the fix [probably got merged](https://nixpk.gs/pr-tracker.html?pr=303877) on `nixpkgs-unstable` only a few hours ago, could you retry?
