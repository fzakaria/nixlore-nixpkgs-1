From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nh-clean: takes 1m on boot
Date: Mon, 28 Apr 2025 07:24:17 +0000
Message-ID: <402401.c2834224377@nixpkgs.nixlore.dev>
In-Reply-To: <402401@nixpkgs.nixlore.dev>
References: <402401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402401#issuecomment-2834224377
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jf-uu but the timer won't trigger the service until it's due, and their `blame` shows the time for the service itself.

Anyway, while I was looking in my logs (my cleanup was scheduled for yesterday), `nh-clean.service` also took a bit more than a minute. The longest specimens were `papirus-icon-theme` (2s), some unnamed sources (x10, between 2-3s; I think these were copies of Nixpkgs, as I was doing a lots of PRs last week), and unused links (11s).
