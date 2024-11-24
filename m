From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Sun, 24 Nov 2024 07:53:20 +0000
Message-ID: <358116.c2495859016@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2495859016
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Thanks anyway for taking a look! And I think yes, using upstream `libgit2` seems difficult, as the fork is described as including quite extensive changes. There is also an [update request](https://github.com/romkatv/gitstatus/issues/428) to `libgit2` 1.8.0 (which would at least include the CVEs). I asked the fork owner in that issue whether there's any chance to see an update to a version containing the CVEs. He [just replied](https://github.com/romkatv/gitstatus/issues/428#issuecomment-2495857361) that currently that's unlikely, also since `gitstatus` uses only a small part of `libgit2` that's not related to the CVEs.

@DaGenix Thanks! I cannot test this right now myself but will do so later. Odd that `x86_64-darwin` doesn't catch the static lib while other platforms seem to do so. I did a quick search about nixpkgs, static libraries and NIX_LDFLAGS. There is a very old, unanswered [question on discourse](https://discourse.nixos.org/t/packaging-a-static-library-properly-and-nix-ldflags/4075) about a static library not being picked up on `x86_64-darwin`. But then, picking up the static library seemingly worked on `x86_64-darwin` in 24.05, so that's probably unrelated.

Given that shared libs were explicitly disabled, I assume there must be some reason for not using them?
