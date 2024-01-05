From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: split outputs to reduce closure sizes w/ cmake fixup
Date: Fri, 05 Jan 2024 09:30:36 +0000
Message-ID: <278643.c1878372592@nixpkgs.nixlore.dev>
In-Reply-To: <278643@nixpkgs.nixlore.dev>
References: <278643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278643#issuecomment-1878372592
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`x86_64-darwin` fails](https://github.com/NixOS/nixpkgs/pull/278643/checks?check_run_id=20190165095), but [the failures](https://logs.ofborg.org/?key=nixos/nixpkgs.278643&attempt_id=cc05f5a1-1b7b-415b-9714-8d8c4269cd1f) seem to be some weird timeouts, and I am not sure if they are related to the changes here... I will try a build with [github actions on darwin](https://github.com/bryango/nix-build-action/actions/runs/7420271957/job/20191325808) (355 derivations, may take a loooong time).

**Update:** oh I understand what is happening, we must rebuild `stdenv-darwin`, which depends on `llvm`, which depends on a bunch of crazy stuff... and it is [failing on my github action](https://github.com/bryango/nix-build-action/actions/runs/7420271957/job/20191325808).
