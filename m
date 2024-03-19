From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 19 Mar 2024 17:23:56 +0000
Message-ID: <294347.c2007744089@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2007744089
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why this field should point to an HTTP-browsable site to begin with

The use cases I personally have are:

* Checking upstream for reports of issues and perhaps fixes for the issues I run into at build-/run-time (for packaging)
* Debugging issues that aren't reported (for packaging, usually)
* Cursory examination of the code (as an end-user)

None of these entail any interest in contributing any code upstream, nor is it even git-specific (!) as some of the other discussion implied - projects using hg, fossil, etc. often have browsable repos as well.

Secondly, when I was new to nixpkgs, I found it fairly confusing to click "Source" on the search page and end up in nixpkgs. I guess this is how other distros (Arch, Debian) also work, it's not as if nixpkgs is unique in this regard, but it's not intuitive to necessarily show packaging concerns on the search page. And if we are doing so already, then I don't see the scope creep of showing yet another useful link with relevance to packaging (and disambiguating them properly, e.g. "nixpkgs source" vs "upstream source" or such).

> But if the repository URL is now auto-computed, that means there is no actual link in the package definition to follow

I can see that, but I'd think that preferable to a bunch of PR churn (thinking back to `meta.mainProgram`). In that case it was far more important to ensure it was set correctly, if at all, whereas in this case of `meta.repository`, I'd rather not have a bunch of new PRs just to set the one field on existing packages, or even force contributors to set such a field on new packages.

> if you can show me a practical usecase where multiple values would be helpful

Mirrors exist to at least increase availability; if one repo is down, I'd still like to be able to view the source.
