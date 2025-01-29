From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Wed, 29 Jan 2025 14:12:56 +0000
Message-ID: <377616.c2621766709@nixpkgs.nixlore.dev>
In-Reply-To: <377616@nixpkgs.nixlore.dev>
References: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616#issuecomment-2621766709
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly not even this gives any output :(
> I've run strace and attached the strace output. Couldn't find anything in that mess, yet, unfortunately.

I am not sure this strace contains the information on the failing process. Towards the end of the file it looks for the srun binary and calls `clone()`, which means the failure probably happens in the child process. 
Thus the problem could also be connected to the PMIx integration. Can you try to run this with an old-school nodefile instead of PMIx?
