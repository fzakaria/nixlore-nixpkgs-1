From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Wed, 05 Mar 2025 04:36:14 +0000
Message-ID: <387155.c2699791433@nixpkgs.nixlore.dev>
In-Reply-To: <387155@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#issuecomment-2699791433
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken on aarch64-darwin since rc2. https://hydra.nixos.org/build/291636334 due to a check of the triple:

`llvm/test/lit.cfg.py`:
```
   if platform.system() == "Darwin":
        
        assert (
            "arm64" in config.host_triple <-- fails
            or "x86_64" in config.host_triple
        )
```
this is due to us setting `config.host_triple` to `aarch64-apple-darwin`.
