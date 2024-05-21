From: "jezcope" <jezcope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot mount bcachefs from lvm raid0 device
Date: Tue, 21 May 2024 13:23:36 +0000
Message-ID: <313350.c2122630786@nixpkgs.nixlore.dev>
In-Reply-To: <313350@nixpkgs.nixlore.dev>
References: <313350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313350#issuecomment-2122630786
X-GitHub-Login: jezcope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's correct. Using the following overlay to my nixpkgs causes everything to work as expected:

```nix
final: prev: { bcachefs-tools = inputs.bcachefs-tools.packages.${prev.system}.bcachefs; }
```

with:

```nix
inputs.bcachefs-tools.url = "github:koverstreet/bcachefs-tools";
```

and this in my `flake.lock`:

```json
    "bcachefs-tools": {
      "inputs": {
        "flake-compat": "flake-compat",
        "nixpkgs": "nixpkgs",
        "utils": "utils"
      },
      "locked": {
        "lastModified": 1715290148,
        "narHash": "sha256-ZmkeYPiCy7vkXnMFbtUF4761K+I+Ef7UbmSY7dJG09U=",
        "owner": "koverstreet",
        "repo": "bcachefs-tools",
        "rev": "3ac510f6a41feb1b695381fa30869d557c00b822",
        "type": "github"
      },
      "original": {
        "owner": "koverstreet",
        "repo": "bcachefs-tools",
        "type": "github"
      }
    },
```
