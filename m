From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 30 Aug 2025 15:36:00 +0000
Message-ID: <351429.c3239348257@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-3239348257
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main things we mark as EOL in `knownVulnerabilities` are highly security‐sensitive things like browsers, JIT engines, cryptography libraries, and so on, where vulnerabilities are both high‐impact and fairly inevitable to occur for a package that doesn’t get updated. (e.g. you do not need to wait four months after the EOL of Qt 5 WebEngine to know that it is going to have severe security vulnerabilities by then – although in reality we did end up neglecting it until then and there were of course multiple severe security vulnerabilities upstream in Chromium by that point.)

Browser engines are also some of the most expensive single builds we have, so the trade‐off of building EOL ones on Hydra seems bad to me, given that – spending significant amounts of Hydra build capacity to make it more convenient for users to wield one of the most dangerous footguns we can offer.

I also think that the UX of removing things that will go EOL during the release cycle ahead of time is much better than having to mark packages `knownVulnerabilities` late in the release’s lifetime. We don’t treat `knownVulnerabilities` as breaking, because the issue is present before we slap a notice on it, but it’s still good to avoid it in cases when we know we’d be hassling users with it outside of a defined update point.

I’m not sure what the user expectations thing has to do with `hydraPlatforms = [ ];`. It’s only that that declaration prevents creating a job for a package but does not prevent other builds from pulling it in; useful semantics or not, it’s what we have.
