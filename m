From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow: When using docker and enabling tracing, processes fail within the docker containers due to paths to /nix/store/bash
Date: Fri, 25 Oct 2024 08:31:23 +0000
Message-ID: <350183.c2437205813@nixpkgs.nixlore.dev>
In-Reply-To: <350183@nixpkgs.nixlore.dev>
References: <350183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350183#issuecomment-2437205813
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand this correctly?

Yes. 

> If I understand that correctly then there are some objections to this (using `/usr/bin/env`) in the comments here:
> 
> ...
> 
> I also pointed to those in my issue in the nextflow repo: [nextflow-io/nextflow#5420](https://github.com/nextflow-io/nextflow/issues/5420).

Yes, I had read those except the issue you raised, so thanks for pointing them out again. I still think what I propose is reasonable because a) it does keep `/bin/bash` wherever possible (and certainly within container instances) and b) the patch set is really small.

 
> I can confirm however that your fix works for my use case.

Okay, I'll open a PR upstream. If it does not get accepted, then we'll need to keep the patch within nixpkgs :shrug: .
