From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torchmetrics: 1.4.3 -> 1.6.1
Date: Wed, 23 Oct 2024 13:31:13 +0000
Message-ID: <350488.c2432191927@nixpkgs.nixlore.dev>
In-Reply-To: <350488@nixpkgs.nixlore.dev>
References: <350488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350488#issuecomment-2432191927
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected it to [this commit](https://github.com/Lightning-AI/torchmetrics/commit/1ac0b63677dd720dd453772239bbc63fe1562d6a).

What is very strange is that this bug happens only:
- on `aarch64-linux`
- within a 3-layer deep downstream dependency (`torchmetrics` -> `pytorch-lightning` -> `pyannote-audio` -> `whisper-ctranslate2`).
