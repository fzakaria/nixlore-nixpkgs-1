From: "iam-angel-val" <iam-angel-val@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Retroarch compiled with only wayland support doesn't launch
Date: Sun, 27 Oct 2024 05:45:23 +0000
Message-ID: <349905.c2439864125@nixpkgs.nixlore.dev>
In-Reply-To: <349905@nixpkgs.nixlore.dev>
References: <349905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349905#issuecomment-2439864125
X-GitHub-Login: iam-angel-val
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out! Just add wayland-scanner to `retroarch-bare`'s `buildInputs` and it launches in wayland no problem!

for anyone wondering how to get HDR working, you should look at [this issue](https://github.com/NixOS/nixpkgs/pull/345805/files#diff-ce83891e02effc12d8975be1cbfe438bfaebf8259f057b3935c5539241cdc85b), and once you've got the package in your config, launch retroarch with the `ENABLE_HDR_WSI=1` envvar. Hope this helped someone, it's great to finally get this working after a couple weeks of trial and error :)
