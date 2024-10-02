From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: adding xdg-desktop-portal-gtk conflicts with GNOME's implementation
Date: Wed, 02 Oct 2024 15:25:01 +0000
Message-ID: <345733.c2388966837@nixpkgs.nixlore.dev>
In-Reply-To: <345733@nixpkgs.nixlore.dev>
References: <345733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345733#issuecomment-2388966837
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been thinking of an alternative implementation:

1. Create a new `options.xdg.portal.gtk.{enable, package}`
2. Enable it in all relevant locations rather than directly adding

Benefits here would be overall deduplication, though in cases of GNOME/standalone compositor it WILL favor gnome. Honestly thats not something I can reasonably think of a fix for that doesnt include manually checking _every single module_ possible.

If the implementation above suffices I will submit a new PR shortly. Just want community feedback.
