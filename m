From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.acme: remove `with lib;`
Date: Tue, 03 Sep 2024 00:43:55 +0000
Message-ID: <339101.c2325420413@nixpkgs.nixlore.dev>
In-Reply-To: <339101@nixpkgs.nixlore.dev>
References: <339101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339101#issuecomment-2325420413
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`with` disables static scope checking for its whole body (i.e. `with lib; if complicatedCondition then … varaible … else …` is a runtime error waiting to happen), and has very unintuitive behaviour around variable shadowing. It’s controversial in general but there’s more‐or‐less consensus to avoid whole file bodies being inside a `with` at this point. (And insofar as my vote as someone who hasn’t touched the ACME code in a few years counts, I’m definitely in favour of dropping it.)

I am personally agnostic to explicit `lib` vs. `let inherit`. I write the former, but the latter is fine too. Opinions seem generally divided on the matter.
