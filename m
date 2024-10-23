From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow: When using docker and enabling tracing, processes fail within the docker containers due to paths to /nix/store/bash
Date: Wed, 23 Oct 2024 08:28:01 +0000
Message-ID: <350183.c2431292402@nixpkgs.nixlore.dev>
In-Reply-To: <350183@nixpkgs.nixlore.dev>
References: <350183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350183#issuecomment-2431292402
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @rollf !

Do I understand this correctly?
- In the branch https://github.com/rollf/nixpkgs/tree/nextflow-trace and the commit https://github.com/rollf/nixpkgs/commit/ef7881768e7b8cebc63cbfb81ae389a0b37fe6df you state that you use this nextflow version: https://github.com/rollf/nextflow/commit/d62a5dd692a329fdd7aad8baf5630c33631fa92f
- There you use `/usr/bin/env` to see where bash is on the host, and also use it within the container to figure out where bash is there

If I understand that correctly then there are some objections to this (using `/usr/bin/env`) in the comments here:
- https://github.com/nextflow-io/nextflow/issues/1598
- https://github.com/nextflow-io/nextflow/pull/2341

I also pointed to those in my issue in the nextflow repo: https://github.com/nextflow-io/nextflow/issues/5420.

I can confirm however that your fix works for my use case.
