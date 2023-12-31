From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Sun, 31 Dec 2023 18:03:49 +0000
Message-ID: <275214.c1873007582@nixpkgs.nixlore.dev>
In-Reply-To: <275214@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#issuecomment-1873007582
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought we can add a bootstrapBinary sourceProvenance and convert the sourceProvenance to it in the wrapper.

Yes that would be neat.

The only issue is that there isn't a _wonderful_ way for users to customize what is considered to be "non-source" at the moment. `allowNonSourcePredicate` is based around making per-_package_ exemptions. It was designed like this to follow the pattern of `allowUnfreePredicate`, which of course has a similar problem.
