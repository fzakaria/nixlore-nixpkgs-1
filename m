From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 14:20:20 +0000
Message-ID: <282034.c1904102903@nixpkgs.nixlore.dev>
In-Reply-To: <282034@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#issuecomment-1904102903
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, and 300 MB is a good reason to work on this.

Note that the saving for openmpi will be even bigger (~700MB -> 150 MB, if I remember correctly; in the next PR).

> I still wonder where you actually want to save these 300 MB. Is it on slurm servers, compute nodes, or where? Will you not have all kinds of development tools, including gcc, installed, anyway?
 
You will save these 300MB on every node where you have a slurm binary in the closure. If you do  not build a package yourself, but just download it from the binary cache there is no need to have the gcc compiler in the closure. 
I would look at it from the perspective of deploying a NixOS configuration - much less to download/copy.
However, the impact on @SomeoneSerge's container images are even bigger.
