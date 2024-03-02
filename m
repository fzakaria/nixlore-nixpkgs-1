From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: find build/test targets with `go list`
Date: Sat, 02 Mar 2024 21:36:27 +0000
Message-ID: <284568.c1974915496@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568#issuecomment-1974915496
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One point I thought about is whether we should move most of the functions we define in the builder into the configure flag

You mean configurePhase?

I think it might be preferable to put this into a setup hook and add this via `nativeBuildINputs` automatically. The hook can then define its own phase. Rust and Python subsystems are essentially doing that these days. This also has the benefit that Go builds become a little more composable: when having a derivation with multiple build steps, simply add the Go hook for the relevant parts[1].

Also, @Mic92 has brought up the valid concern about too long argument lists which I agree with. I think testing whether this would happen with e.g. kubernetes is a good indication on whether we need to take care of that or not. See also my suggestion about how to do that in https://github.com/NixOS/nixpkgs/issues/285362#issuecomment-1974910576.

When these two things are done - I'm happy to assist if needed - I'm happy to help finding and fixing regressions, this is a very nice change that I'd really love to see in 24.05.

[1] Sure, there's still the topic on how to get dependencies then, but it's still a step forward.
