From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Sun, 04 Feb 2024 21:23:40 +0000
Message-ID: <286172.c1925921791@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1925921791
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no special handling anywhere because python uses an octal literal as default for the mode, so the default value is actually 0o666, which is 438 in decimal.

Yeah, can confirm that code-wise.

Rereading your previous comment, I think I misunderstood the "interprets it as octal" part and thought that you specified the decimal number which lead to the error not the other way round, sorry for that!

>  I think yaml supports octal literals using the same 0o-syntax, so that's how we should specify the mode.

Quickly checked that you can indeed write `0666` in YAML to get a base8 int, so that's probably what we'll want to output.

But without being able to express octal numbers in Nix (and I'm not _entirely_ sure if I'll like it then) I strongly dislike the `mode` to be a number, so I stand by my suggestion to use a string with coercedTo and strict validation.
