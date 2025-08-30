From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 30 Aug 2025 10:17:48 +0000
Message-ID: <351429.c3239170176@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-3239170176
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is that happening? The docs for knownVulnerabilities that I read are this:
> 
> Recently packages are rather outright removed if they go EOL within a release cycle even if it is towards the end of it which often forces early migrations and extra stress. That makes very much sense if the EOL date is a few weeks after the release leaving us with a very long period of time with no support but not if the EOL date almost high fives our very next release.

I can see a compromise:
- implement `meta.problems`: https://github.com/NixOS/rfcs/pull/127
- Make "EOL" a distinct problem from "knownVulnerabilities"
- Similar to insecure, give an eval failure for EOL software that can be ignored.
- Keep building EOL packages, but don't build insecure packages.

> This is a very unintuitive behavior and does not match most user expectations. When doing nix-build then you are prompted for those cases and IIRC the package rebuild count is also not honoring those packages. I don't think hydra should treat packages much different as we do when creating PRs as we otherwise might unintentionally break packages without having any chance of knowing it which is very frustrating.

Yeah, that's correct. We don't eval insecure packages. We'd need better eval to be able to keep doing that for insecure packages *without* listing them as hydra-rebuilds and possibly also *without* building them by default with nixpkgs-review, I'd say. I'm not opposed to that either, but it's not straight forward to implement.
