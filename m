From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Ollama in 24.05 Stable
Date: Thu, 06 Jun 2024 03:50:49 +0000
Message-ID: <316919.c2151360210@nixpkgs.nixlore.dev>
In-Reply-To: <316919@nixpkgs.nixlore.dev>
References: <316919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316919#issuecomment-2151360210
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I have been unable to reproduce this build failure. I tested both cpu and rocm (since your logs look like you're building with `acceleration = "rocm";`), but both built fine for me on nixos-24.05.

I have two theories at the moment.
1. Maybe you just happened to get a bad version of nixpkgs where a dependency was temporarily broken. This has happened in the past.
2. Maybe building the rocm version of ollama is so resource intensive (cpu and memory) that it's causing your computer to choke on it while it's building. Even on my pc, which is rather high end with a 12 core ryzen 7900x, enabling rocm takes a long time to compile. I haven't timed it, but probably 20+ minutes.

Theory 1 is relatively easy to test, so I would appreciate it if you would do so by rebuilding ollama again after updating your channel/flake lockfile.

If the newest version of nixpkgs still has this problem, then theory 2 seems likely.  If this is the case, then the only solution I can think of would be to cache the rocm (and cuda) binaries and dependencies. However, I don't currently know how to do this, so it would take some time while I find and ask people who know more than I do.

Since you say that nixos-23.11 works fine for you, this does make me doubt theory 2 somewhat, since I don't have any idea what could have changed to cause such a drastic drop in compilation performance. However, I don't have any other ideas at the moment.

Once you get back to me with the results of testing the newest version of nixos-24.05, I can plan more from there.
