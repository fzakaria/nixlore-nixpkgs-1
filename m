From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite: 3.48.0 -> 3.50.1
Date: Fri, 09 May 2025 19:36:56 +0000
Message-ID: <398702.c2867704321@nixpkgs.nixlore.dev>
In-Reply-To: <398702@nixpkgs.nixlore.dev>
References: <398702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398702#issuecomment-2867704321
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @trofi. 

Okay: latest, rebased-onto-latest `master` is now on 3.49.2 and _appears_ to build correctly? (including static).

- The fixes to upstream .2 for static compilation appear to have helped.
- Initial commits of mine added `tcl` to the build to get based static build errors. **However**, if you crawl the repository, you'll note that there are several notes about tcl being somewhat broken in static builds, so from what I can tell most static builds skip inclusion of tcl entirely. Adding it as a build input got _further_ in static builds, but it breaks (unfixable-y) later on in the build.
  
  This obviously means that static build slack tcl support, but it's consistent with past behavior, so I think it's okay for now. Later changes can attempt to reconcile it if necessary.

Let's watch the builds and see how it goes.

Also: I know 25.05 is in progress but is it worth bringing this update to the attention of the release schedule? This version resolves some annoyingly high-severity CVEs and I imagine we'll get peppered with asks for this until it lands in a release. I don't feel strongly about it but this is a kind-of-critical window that'll it'll probably miss otherwise. Functionally I'd expect sqlite to behave the same with a minor release, but the build system changes do probably introduce some risk.
