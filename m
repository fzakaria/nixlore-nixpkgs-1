From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux/jitterentropy_rng: module doesn't load in stage 1(?)
Date: Sat, 07 Sep 2024 13:54:00 +0000
Message-ID: <274709.c2335194534@nixpkgs.nixlore.dev>
In-Reply-To: <274709@nixpkgs.nixlore.dev>
References: <274709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274709#issuecomment-2335194534
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you look what `dmesg` had to say? I have a similar problem but with built-in `jitterentropy_rng`:
```
jitterentropy: Initialization failed with host not compliant with requirements: 9
```

While researching my problem (probably related to self tests), i also found reports of it being dependent on the clocksource being initialized: https://patchwork.kernel.org/project/linux-renesas-soc/patch/20190521184622.37202-1-ebiggers@kernel.org/. This patch seems to be present in 6.6.48 which is currently included in `nixos-unstable`.

if the clocksource was responsible in your case, `dmesg` should say:
```
jitterentropy: Initialization failed with host not compliant with requirements: 2
```
