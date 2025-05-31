From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wuimg
Date: Sat, 31 May 2025 09:44:09 +0000
Message-ID: <405934.c2924804895@nixpkgs.nixlore.dev>
In-Reply-To: <405934@nixpkgs.nixlore.dev>
References: <405934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405934#issuecomment-2924804895
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all. I have been communicating with the author with `wuimg` and they have now added a `LICENSE` and set up tagged releases to help with the build process. They have also fixed the `icu-uc` dependency problem and the hard-coded `/usr/share` paths, which is great.

I am struggling with one more thing though. There is another optional executable called `wuconv` bundled along with `wu`, which does pure software conversion between image formats. I have been trying to also build `wuconv` as it does not build by default. The problem I am coming across, however, is that I cannot seem to be able to override the default `buildPhase` or `installPhase` (writing custom phases seems to do nothing).

It seems that this is caused due to the use of `meson` which has hooks that run entirely different phases. I am looking through some Nix docs but cannot seem to find any way of actually doing this in a succinct way. There's apparently a `dontUseMesonConfigure` to disable the entire hook, but I was wondering if there is a better way.
