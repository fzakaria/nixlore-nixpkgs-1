From: "jrick" <jrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Tue, 09 Apr 2024 00:55:52 +0000
Message-ID: <297154.c2043948387@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154#issuecomment-2043948387
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to run all of the regression tests then we would need openssh as a build input.

That said, I don't see checks being disabled and was quite curious why they were passing.  According to the logs nothing is being tested! The regress directories are being entered by make, but no tests are ran.  I'm unsure if this is expected or a issue with the got-portable port.

(I also imagine it would not be very useful to drop in a different ssh implementation, since got is developed on openbsd and built with openssh in mind.  Some of the features rely on openssh-specific behaviors and flags.)
