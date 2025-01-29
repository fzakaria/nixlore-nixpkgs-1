From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Wed, 29 Jan 2025 09:49:53 +0000
Message-ID: <377616.c2621156513@nixpkgs.nixlore.dev>
In-Reply-To: <377616@nixpkgs.nixlore.dev>
References: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616#issuecomment-2621156513
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a nasty bug.

> forcing to use TCP does not help, e.g. mpiexec --mca btl tcp,self

For clarification: does it also crash when you are on non-omnipath nodes?

You could try also `--mca btl tcp,self,^uct,^ofi`, to suppress non-tcp based comms.
Have you also tried to switch the message transport layer? This MCA has an omnipath specific module, e.g. `--mca mtl ofi,^psm2 ` (and vice versa). Moreover, the osc and pml MCA modules run on ucx and offer potential alternatives.
In addition you could also turn on verbose mode for the MCA  modules to see what ompi actually selects: `--mca btl_base_verbose 1 --mca mtl_base_verbose 1 --mca pml_base_verbose 1 --mca osc_base_verbose 1`
