From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kicad-unstable
Date: Wed, 20 Nov 2024 00:33:55 +0000
Message-ID: <335003.c2487047662@nixpkgs.nixlore.dev>
In-Reply-To: <335003@nixpkgs.nixlore.dev>
References: <335003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335003#issuecomment-2487047662
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's the other way around. The commit that added that code was only added two weeks ago:
https://gitlab.com/kicad/code/kicad/-/commit/9f579f787bc6b62ca456f87f92d8e96107b24206

We're actually taking the _top_ branch, which was fine when libgit2 was version 1.8.3. But now that libgit2 has updated to 1.8.4 in nixpkgs, we _should_ be taking the _bottom_ branch, but we're still using sources older than when that commit was made, so we're still taking the top branch.

Possibly we could add in a patch to apply that change to all of our kicad derivations? Either that or have kicad use version 1.8.3 of gitlib2 until everything is worked out upstream
