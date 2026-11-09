From: "mitchallain" <mitchallain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `runPhase` subshell and exit status
Date: Mon, 09 Nov 2026 21:08:38 +0000
Message-ID: <363423.c6751511934@nixpkgs.nixlore.dev>
In-Reply-To: <363423@nixpkgs.nixlore.dev>
References: <363423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363423#issuecomment-6751511934
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I don't see a way forward with this approach, sadly. Maybe you have something you can drive towards that doesn't have these issues.

I think I arrived at a similar conclusion (I noted problem 1 in an update to the PR description). I'll go ahead and close this. 

In case it may be useful to others, I'm primarily doing C++ dev with cmake, and the `runPhase` workflow was a way to capture any derivation specific build config (e.g., `cmakeFlags`) which is lost when doing bare `cmake .. && ninja` in the devshell.

Since then, I've found other solutions that allow using the build tools directly without invoking the stdenv build phases.
