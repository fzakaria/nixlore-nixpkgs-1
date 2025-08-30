From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 30 Aug 2025 17:47:46 +0000
Message-ID: <351429.c3239425921@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-3239425921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see a compromise:
> - implement `meta.problems`: https://github.com/NixOS/rfcs/pull/127
> - Make "EOL" a distinct problem from "knownVulnerabilities"
> - Similar to insecure, give an eval failure for EOL software that can be ignored.
> - Keep building EOL packages, but don't build insecure packages.

Those are all pretty good ideas to make this problem less painful. 👍🏼 


> I was wrong here. We _do_ eval insecure packages and they are also listed in the rebuild counts. They are just not built by hydra. `nixpkgs-review` tries to build them but will fail without explicitly allowing insecure packages - IIRC, these are then listed as "broken" in its output.
> 
> So there are no eval regressions to assume for insecure-marked packages.

😆 we should make this somehow less confusing as even we are pretty confused by it and regularly confuse things.
