From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity-tools.buildImage: non-deterministic
Date: Tue, 19 Mar 2024 22:39:57 +0000
Message-ID: <279250.c2008283391@nixpkgs.nixlore.dev>
In-Reply-To: <279250@nixpkgs.nixlore.dev>
References: <279250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279250#issuecomment-2008283391
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A prospective solution is to patch apptainer and/or sif-tool to clean out (conditionally) the impurities (UUIDs and timestamps). Note that spoofing the time isn't feasible because golang doesn't use libc
