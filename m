From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridgectl: could not find yabridge-host.exe
Date: Fri, 18 Apr 2025 13:06:28 +0000
Message-ID: <399465.c2815416974@nixpkgs.nixlore.dev>
In-Reply-To: <399465@nixpkgs.nixlore.dev>
References: <399465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399465#issuecomment-2815416974
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mapperfr! It looks like the wayland variant of wine is having issues initializing the display. As far as I know, wayland isn't supported in yabridge.

Since people kept running into problems with staging updates, I recently submitted a change to pin wine to a known working version: #396982. 

I'd recommend that you remove the override on `yabridge` & `yabridgectl` and update the nixpkgs input (since It looks like your current version (42a1c966be226125b48c384171c44c651c236c22) doesn't include #396982).
