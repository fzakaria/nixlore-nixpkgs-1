From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Wed, 29 Jan 2025 13:49:32 +0000
Message-ID: <377616.c2621707600@nixpkgs.nixlore.dev>
In-Reply-To: <377616@nixpkgs.nixlore.dev>
References: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616#issuecomment-2621707600
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For clarification: does it also crash when you are on non-omnipath nodes?

Hm, I can not easily tell, I'm afraid. I only have pure Omnipath clusters with multiple nodes at hand to test 😬 It works on single nodes, though, and also on our workstations.

> You could try also --mca btl tcp,self,^uct,^ofi, to suppress non-tcp based comms.

Unfortunately no change.

>  --mca mtl ofi,^psm2 (and vice versa). 

Also crashes without any visible logs, no change either. Also not with `osc` and `pml`

> --mca btl_base_verbose 1 --mca mtl_base_verbose 1 --mca pml_base_verbose 1 --mca osc_base_verbose 1

Interestingly not even this gives any output :(
I've run strace and attached the strace output. Couldn't find anything in that mess, yet, unfortunately.
[strace.txt](https://github.com/user-attachments/files/18588505/strace.txt)

> What exactly works and what doesn't?

* NixOS 24.05 -> works
* NixOS 24.11 -> does not work
* Nixpkgs-unstable -> does not work
* commit https://github.com/NixOS/nixpkgs/commit/75897919c7575d17563bc77235994c7c8245b572 -> works (before 4.1 -> 5.0 upgrade)
* commit https://github.com/NixOS/nixpkgs/commit/bf35ff5b8c1d5c999437b96de4ad4c317d293bb9 -> does not work (after 5.0 upgrade)

Hope this helps in making it clearer what works :)
