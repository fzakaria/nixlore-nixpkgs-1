From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/obs-studio: init
Date: Mon, 29 Jan 2024 21:52:55 +0000
Message-ID: <282903.c1915638253@nixpkgs.nixlore.dev>
In-Reply-To: <282903@nixpkgs.nixlore.dev>
References: <282903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282903#issuecomment-1915638253
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed ! Could you link me to some resource on how to implement such a test ? I was not able to find examples in the repo...

I see the following challenges and possible solutions without having tried it:

 * We need a graphical environment. This is easy and there are lots of examples in the tests, just grep for tests that include `./common/x11.nix`.
 * OBS needs to be configured. You could just put some configs for scenes and profiles in the test users home directory for this. As far as I can see these are inis, so this should be quite easy. Not sure if obs can be called with a specific config file or directory.
 * Starting streaming automatically could be accomplished by starting obs with `--startstreaming`.
 * You need an endpoint to stream to and check if the stream is being received. I'm currently very fond of `mediamtx` which I am hosting for restreaming purposes. There is a NixOS test for mediamtx you can look into. You could also use the `nginx-rtmp-module` as an alternative.

If you need more assistance you can also message me on matrix.
