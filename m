From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwjs 0.85: process_memory_range.cc(75) read out of range
Date: Fri, 03 May 2024 17:15:48 +0000
Message-ID: <308565.c2093440752@nixpkgs.nixlore.dev>
In-Reply-To: <308565@nixpkgs.nixlore.dev>
References: <308565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308565#issuecomment-2093440752
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `libGL` is missing.

I tried this and it worked:

`LD_LIBRARY_PATH=/nix/store/qady90492hsb01i96amgb8z6q24bv9kd-libGL-1.7.0/lib nix run github:emmanuelrosa/nixpkgs-nwjs-0.85-issue#hello-nwjs-0_85`

I bet adding `libGL` to `nwEnv` in the nwjs package will fix it.
