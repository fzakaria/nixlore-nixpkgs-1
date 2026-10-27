From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval check not catching certain eval errors
Date: Tue, 27 Oct 2026 19:19:48 +0000
Message-ID: <397184.c6451366695@nixpkgs.nixlore.dev>
In-Reply-To: <397184@nixpkgs.nixlore.dev>
References: <397184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-6451366695
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying to add a warning/error and fix all the packages that cause it.  If I understand this issue correctly, it seems like there's not really a good way to do it at the moment.

Using `throw`:

- (1) `eval-release.sh` is broken because lots of things it tries to evaluate fail
- (2) `nix-build ci -A eval.full` omits the packages that throw, but doesn't log the messages

Using `lib.warn`:

- (3) `nix-build ci -A eval.full` fails on warnings, but only prints `evaluation warning: ...` and makes it difficult to find the offender

So the best option seems to be doing (2) and then looking at the removed packages.

Does that make sense, or am I missing something?
