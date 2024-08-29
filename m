From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Thu, 29 Aug 2024 19:18:20 +0000
Message-ID: <337289.c2318685319@nixpkgs.nixlore.dev>
In-Reply-To: <337289@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#issuecomment-2318685319
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that proprietary drivers will go away some time, wouldn't it better to set default value of `nvidia.open` to `nvidia.package.preferOpen` (This flag does not yet exists, it should be added and set to `true` for recent versions) depending on `stateVersion`?
Thus making all the new installations default to open-source driver for new gpus, and remain closed for older gpus

```nix
config.nvidia.open = mkDefault (config.system.stateVersion > "24.XX" && config.nvidia.package.preferOpen);
```
