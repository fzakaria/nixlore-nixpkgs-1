From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Sun, 25 Aug 2024 22:33:37 +0000
Message-ID: <327653.c2309020683@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2309020683
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we have an outdated v8 package in Nixpkgs and #147506 introduced a libv8 output for Node.js package with v8 static library.

I haven’t really touched libv8 part in this PR aside from removing special case for `$AR` that doesn’t support response files (see https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1680160722), but looks like I’ve missed that these object files are actually under completely different paths when built with Ninja (line 349 in particular does not match any files).

https://github.com/NixOS/nixpkgs/blob/7cef6cddcdae63fed6b5f93c03edca7e8cce5823/pkgs/development/web/nodejs/nodejs.nix#L346-L351
