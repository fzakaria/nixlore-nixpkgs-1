From: "wxyangf" <wxyangf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python_module/fastapi does not expose the CLI program
Date: Wed, 24 Jul 2024 19:09:45 +0000
Message-ID: <311161.c2248723061@nixpkgs.nixlore.dev>
In-Reply-To: <311161@nixpkgs.nixlore.dev>
References: <311161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311161#issuecomment-2248723061
X-GitHub-Login: wxyangf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not backported to 24.05 afaict. So might be worth keeping around until that's result. I just tested it on my system with 

`nix-shell -p python311Packages.fastapi` 

and the result is still

```
[nix-shell:~/test_fastapi_issue]$ fastapi
fastapi: command not found
```

with my system flake.lock nixpackages being: 

```
"nixpkgs": {
      "locked": {
        "lastModified": 1721686456,
        "narHash": "sha256-nw/BnNzATDPfzpJVTnY8mcSKKsz6BJMEFRkJ332QSN0=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "575f3027caa1e291d24f1e9fb0e3a19c2f26d96b",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-24.05",
        "repo": "nixpkgs",
        "type": "github"
      }
    }
```

which as far as i can tell is the most recent commit.
