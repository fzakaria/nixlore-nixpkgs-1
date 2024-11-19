From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars.withoutCheck: init
Date: Tue, 19 Nov 2024 21:21:57 +0000
Message-ID: <339303.c2486778682@nixpkgs.nixlore.dev>
In-Reply-To: <339303@nixpkgs.nixlore.dev>
References: <339303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339303#issuecomment-2486778682
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`replaceVars.withoutCheck` has the problem that it will disable **all** of the checkPhase - losing many of the benefits. Instead, it would be much better to disable the check only for *some* of the arguments and thus allow checking for other unreplaced patterns.

I took this approach in #357395.

> Thinking about alternatives to this, what if there was an alternative to `replaceVars` that doesn't return a derivation, but rather a command string, which when run returns the substituted path?

I tried, but couldn't really think of a nice user interface for this.
