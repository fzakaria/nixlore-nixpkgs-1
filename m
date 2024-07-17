From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Wed, 17 Jul 2024 21:42:14 +0000
Message-ID: <324693.c2234371351@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2234371351
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel that is a missunderstanding of how nixpkgs work.. Nixpkgs seems to in general have a very fast response to security issues (often faster than other distros) which is why [Nixium]{https://github.com/NiXium-org/NiXIum) is currently using that in tasks that are considered mission-critical on high-security environment.
> 
> It's true that it might take X time for packages to be updated, but security is prioritized and afaik worst case you if the cache can't be built fast enough you will have to compile the package yourself.
> 
> So please don't treat nixpkgs are inherently insecure [...]
> 
Nixpkgs is not inherently insecure, but as you stated, we have no way to upload security fixes without waiting for a channel rebuild. Security fixes are indeed merged remarkably quickly, but the issue is in the time between PR merged and channel updated. As there is no way to respond to security issues without waiting for the embargo to end and produce a PR with a security fix, Nixpkgs lags behind other distros who have access to pre-disclosure lists and can provide pre-built security patches when the embargo ends.
> [...] and treat the Xen Security more seriously.. Reading the Xen source code and security recommendations from upstream there seems to be a potential for us to miss something critical so i would prefer Xen upstream involved.
> 
While security is paramount for Xen, I'm not sure this is feasible. As I stated, improved security workflows would require major changes to the current Nixpkgs packaging process, and the best we can do is patch this derivation as soon as the embargo ends.

I'm still not convinced how the upstream developers can help us here, though. I feel like we'd be wasting their time.
> In terms of Nix i don't think it's difficult language to read and understand (never seemed to have been an issue for other devs for my things as it's basically just shell scripting with JSON around it that is unimportant), but it is a difficult language to write and master.. So i don't think that the language is a barrier if needs be it can be explained to them what we are doing and why.
> 
But why exactly would they want to be taught Nix? Packaging is historically a downstream concern, and this Xen does follow all of the security recommendations that were documented, as far as I'm aware. Most of the Xen developers are employees of big companies paid to work on the hypervisor, and I doubt they'd be willing to review PRs for us; at least until we become a major distro for Xen dom0s.
