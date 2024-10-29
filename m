From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: workaround idle inhibit not working in Firefox
Date: Tue, 29 Oct 2024 20:47:48 +0000
Message-ID: <348792.c2445299968@nixpkgs.nixlore.dev>
In-Reply-To: <348792@nixpkgs.nixlore.dev>
References: <348792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348792#issuecomment-2445299968
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teutat3s This is incorrect. `xdg.portal.config.sway.default` should still be `lib.mkDefault [ "wlr" "gtk" ]`. You cannot only have `gtk`; you also need `wlr` portal. Also, you should have added the `mkDefault`. Now users of the module cannot modify the portals when necessary.
