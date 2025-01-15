From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: refactor to support finalAttrs pattern
Date: Wed, 15 Jan 2025 00:57:13 +0000
Message-ID: <354999.c2591411568@nixpkgs.nixlore.dev>
In-Reply-To: <354999@nixpkgs.nixlore.dev>
References: <354999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354999#issuecomment-2591411568
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why you believe this. PRs to master are definitely allowed to cause rebuilds, even lots of rebuilds.

Quoting the contributing guide:

> The staging workflow exists to batch Hydra builds of many packages together. [...] It works by directing commits that cause [mass rebuilds](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds) to a separate staging branch that isn't directly built by Hydra.

And while the definition of mass rebuilds is not "formally defined", the guide does give us a marker for it by saying:

> As a rule of thumb, if the number of rebuilds is over 500, it can be considered a mass rebuild

So while yes, this is on a case-by case (such as in the `rsync` patch above, which was done due to it being a security fix and staging-next being blocked), it's perfectly reasonable to assume mass rebuilds are only fit for staging a vast majority of the time (as is the case with nearly every PR in your search link)

Regarding this patch specifically, it is causing rebuilds of *every* Rust package and it's dependents -- totaling up to over 31k packages -- for something that doesn't actually change the behavior of binaries. I think Toma was correct in targeting staging here
