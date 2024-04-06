From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxruntime: fix build with cudaSupport
Date: Sat, 06 Apr 2024 13:03:54 +0000
Message-ID: <293768.c2041076625@nixpkgs.nixlore.dev>
In-Reply-To: <293768@nixpkgs.nixlore.dev>
References: <293768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293768#issuecomment-2041076625
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NiklasGollenstede Thank you, I rebased it locally to current master and reproduced both the fixup phase error and the fixed build with the PR's changes.

@studer-l The python package should be fairly fast (~20s on my machine), so I assume you're talking about onnxruntime itself, which indeed is fairly greedy with RAM in respect to cpu cores. You can use `--cores` to adjust as necessary, with `--cores 2` I peaked at ~35GB.
