From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Tue, 29 Oct 2024 23:43:35 +0000
Message-ID: <351429.c2445521579@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-2445521579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change would allow us to freely set meta.knownVulnerabilties on any package no matter where in the dependency tree it is without having to worry that people are being gated and actively kept away from using the package or peer dependencies or having to disable parts of tests. See for example js2py #349550 where we are now no longer running tests in some packages. I also don't think that building js2py on hydra should have a security impact, builds have no network access as otherwise exploiting hydra would be dead easy.

---

I think if any package would have such a described supplychain attack we should remove it immediately instead of actively marking it with knownVulnerabilities and then still letting others build it and be exposed to the exact same issue. Not removing the package in that situation is absurd.

Also how much does knownVulnerabilities protect us really? It is usually set afterwards at which point we already build the code on the builders probably at least once. Do we just hope no one knew how to exploit the vulnerability before we set it and hopefully no old job is restarted?

> I also just don’t think it’s a good use of resources for us to spend CPU cycles, storage, and bandwidth on building old browser engines, end‐of‐life Node.js versions, insecure JDKs

We have meta.hydraPlatforms for this exact use case and right now we are abusing knownVulnerabilities for it. Should we migrate all current knownVulnerabilities for bigger to compile packages to an empty hydraPlatforms to free resources?

> with the same convenience as other packages

You still need to allow them, you just don't need to build them afterwards. What alternatives do users have when they sometimes just cannot migrate away from that package for a variety of reasons? Not all CVEs do always apply.
One option would be to just not upgrade nixpkgs at all to keep a cache and stay on an old version for potential a longer amount of time. That would be even worse!

> I also see a dynamic where maintainers actively do not mark things as unstable exactly because they want to avoid tripping over the Hydra situation. I would love to give an example, but I don't have a specific one.

One example where we hack around this already is resholve through oil because that still uses python 2.7 which CVEs don't really apply to it.

---

We had this already in #233028 which I kinda forgot about.
