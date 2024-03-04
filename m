From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building an ISO from a flake doesn't ensure that experimental-feature flakes is enabled, so `<nixpkgs>` does not evaluate
Date: Mon, 04 Mar 2024 01:44:01 +0000
Message-ID: <292465.c1975508388@nixpkgs.nixlore.dev>
In-Reply-To: <292465@nixpkgs.nixlore.dev>
References: <292465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292465#issuecomment-1975508388
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

> I don't think this is a major problem to do, since by having encountered this problem in the first place, our user has already been using flakes!

This does not necessarily follow, I build my installers inside a flake but they get distributed to users who don't have any opinion on the concept. I don't think it's a big deal but is worth noting.

> Another secondary bug is that the channel is copied twice to ISOs: possibly we should either disable the channel for ISOs generated with the flake pins, or we should disable the flake pins on ISOs.

I see this as a big problem considering I am trying to build minimal ISOs and we are trying to conserve cache space. I think disabling the flake pin makes more sense, or figure out how to redirect it to the channel?
