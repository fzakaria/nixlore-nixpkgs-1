From: "classic-ally" <classic-ally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: add multiple URLs for fetching SDK
Date: Sun, 16 Mar 2025 15:34:39 +0000
Message-ID: <385650.c2727503496@nixpkgs.nixlore.dev>
In-Reply-To: <385650@nixpkgs.nixlore.dev>
References: <385650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385650#issuecomment-2727503496
X-GitHub-Login: classic-ally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy this is causing backport issue, see [here](https://github.com/NixOS/nixpkgs/pull/389000)

It is quite a simple issue to fix; 24.11 release supports more SDK versions than unstable (10.12 to 10.15) on x86_64-darwin, so we need to switch them to using `urls` too or else it fails. 

I have made the changes in [my own fork of nixpkgs](https://github.com/classic-ally/nixpkgs/tree/backport-385650-to-release-24.11). It adds multiple URLs for the 10.12-10.15 SDK series.

However, as the backport PR is created by nixpkgs-ci, I have no permissions to merge into this backport; it would be appreciated if you had any input on how to get this merged for backport (as I cannot adjust on my `apple-sdk-url-fix` branch as obviously unstable does not support these older 10.x SDKs).

Cheers!
