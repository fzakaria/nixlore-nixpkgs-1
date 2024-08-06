From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flaresolverr package and module do not work
Date: Tue, 06 Aug 2024 18:06:20 +0000
Message-ID: <332776.c2271857257@nixpkgs.nixlore.dev>
In-Reply-To: <332776@nixpkgs.nixlore.dev>
References: <332776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332776#issuecomment-2271857257
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it seems that the test was written, but not actually run before merging...

It was. The checks on the last set of commits timed out on the rebuild of Chromium, since @K900 added a build from the source. You can see successful checks on earlier commits (e.g., [here](https://github.com/NixOS/nixpkgs/runs/27281962035)). 

Also, I've been running FlareSolverr since I created the PR, which was exactly a month ago.

The issue you are experiencing exists since the [update](https://github.com/NixOS/nixpkgs/pull/330023) of Chromium to version 127, and is actually related to the [Selenium](https://github.com/SeleniumHQ/selenium)'s Python library getting stuck at the creation of the base class [here](https://github.com/FlareSolverr/FlareSolverr/blob/a798561338f6bcbe4b9b3f5dad9b8a4fd3b16ab3/src/undetected_chromedriver/__init__.py#L474-L478). I've created https://github.com/NixOS/nixpkgs/pull/332066 to update Selenium in Nixpkgs, but the issue still persists at that build. Switching back to Chromium 126 worked fine at the time of testing.

I haven't really investigated it beyond that point, yet. That said, I'm pretty sure it's an upstream issue.
