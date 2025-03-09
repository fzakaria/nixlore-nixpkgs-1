From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Sun, 09 Mar 2025 17:05:43 +0000
Message-ID: <384323.c2708964554@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2708964554
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried looking further into the Darwin issue but got nowhere. I *did* find that issue, and I agree it seems most likely to be the problem. Not sure if we should hold up because of Darwin issues, though.

BTW @normalcea I'm not sure I agree with all of those changes:

- Re-introducing `with` seems like a mistake. For these really short lists, it hardly saves any typing anyways, but it adds potential footguns due to the unintuitive scoping rules of `with`, and the minor but unnecessary performance hit of bringing in a large scope like `lib.maintainers`.
- Are you absolutely sure all of those dependencies are not needed? I'm sure Ruffle/winit still supports X11 targets, do they no longer need those libraries to do so?
- I don't know if `repo = finalAttrs.pname` makes sense. If you were to override the `ruffle` derivation, and change the pname to say `ruffle-with-tools`, it would presumably try to pull `github:ruffle-rs/ruffle-with-tools` which is obviously annoying and not very useful, and it doesn't save any typing or make the code any clearer.

I don't have much of a strong opinion on the other changes though.
