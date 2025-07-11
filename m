From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs should do something to stop line endings being converted to CRLF
Date: Fri, 11 Jul 2025 12:50:00 +0000
Message-ID: <423762.c3062217710@nixpkgs.nixlore.dev>
In-Reply-To: <423762@nixpkgs.nixlore.dev>
References: <423762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423762#issuecomment-3062217710
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed I can reproduce the problem, and my naive attempt at using `.gitattributes` at https://github.com/me-and/nixpkgs/tree/crlf means the build works.  I'm currently checking what I've broken instead...

For context, I used the workflow suggested in the `gitattributes(5)` man page under "End-of-line conversion". That resulted in a bunch of files that are in the nixpkgs repo being converted from CRLF to LF line endings, mostly patch files. I'm not entirely clear on whether `patch` will handle that change cleanly or not; if it doesn't then the solution here will need at least a little bit more intelligence to avoid unexpectedly changing the line endings of files that do need CRLF.
