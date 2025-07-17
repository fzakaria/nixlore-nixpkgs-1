From: "half-duplex" <half-duplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Thu, 17 Jul 2025 02:28:03 +0000
Message-ID: <418799.c3082225292@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-3082225292
X-GitHub-Login: half-duplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it like this, though maybe `HF_HOME` would be better?
```nix
config.services.immich.machine-learning.environment = {
    HF_XET_CACHE = "/var/cache/immich/huggingface-xet";
};
```

Upstream upstream issue: https://github.com/huggingface/xet-core/issues/417
