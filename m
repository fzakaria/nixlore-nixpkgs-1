From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package collision for llama-index
Date: Thu, 10 Jul 2025 04:24:09 +0000
Message-ID: <300426.c3055374495@nixpkgs.nixlore.dev>
In-Reply-To: <300426@nixpkgs.nixlore.dev>
References: <300426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300426#issuecomment-3055374495
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that the problem is that `llama-index` has the `project.toml` which inject `llamda-index-cli` to `$out/bin`. However, as a meta package, one of the sub package `llamda-index-cli` also want to generate `$out/bin/llama-index-cli`, which causes the conflict.

My solution is to simply add a `postPatch` to get rid of that line in `project.toml` (I basically removed the entire scripts section ... thank you claude code). And it worked.

More specifically, [this](https://github.com/nixvital/ml-pkgs/blob/main/gen-ai/part.nix#L19-L31) is what I did to make it build.
