From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgraphics: revert switch to spng
Date: Wed, 04 Jun 2025 14:29:25 +0000
Message-ID: <413682.c2940265584@nixpkgs.nixlore.dev>
In-Reply-To: <413682@nixpkgs.nixlore.dev>
References: <413682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413682#issuecomment-2940265584
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. So currently, `libspng` is failing to build, see the log of CI: https://hydra.nixos.org/build/298695966/log
So, some fix is needed, or hyprland will be *hard* broken (as in, build failure broken). While this is technically only a test failure of spng, it shows obvious bitrot. Which is obviously problematic.

`libspng` is an alternative implementation of `libpng`. `libpng` has seen countless CVEs in the past, and there is no good reason why spng would magically not have similar issues. If there were an actual reasoning in the original commit adding this new external dependency, maybe this patch wouldn't have been the first choice. As it stands, the upstream commit was at best neglectful, at worst malicious.

Yes, the cairo api is a "toy api" indeed - But you are not using any features of `spng` not present in cairo, and you did introduce (though, adimittedly, also fix) security issues.

From a packager perspective, we are responsible for keeping our users safe. That includes not packaging questionably bitrotten dependencies into central software such as a WM.

Clearly this patch can't be upstreamed as is. But at least, try to explain why you absolutely *need* spng. Specifically: Why is cairo not currently sufficient, and why not use the *maintained* `libpng` for advanced png functionality?
