From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Thu, 18 Sep 2025 14:33:12 +0000
Message-ID: <418799.c3307810222@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-3307810222
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/huggingface/xet-core/pull/426 landed in our version of hf-xet a long time ago (though not on 25.05), and I don't see any mention of code from hf-xet in the logs people posted, I think the issue is with huggingface-hub itself.
If
```nix
services.immich.machine-learning.environment = {
    HF_XET_CACHE = "/var/cache/immich/huggingface-xet";
};
```
fixes it that probably means https://github.com/huggingface/huggingface_hub/blob/3d19ed423be966a0ddb3065d64ba291bc1b0734c/src/huggingface_hub/constants.py#L292 is at fault. I posted a comment on https://github.com/huggingface/xet-core/issues/417#issuecomment-3307798318.
Does someone want to open a PR at huggingface-hub to fix this?
