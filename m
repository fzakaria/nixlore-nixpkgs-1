From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ath{10,11,12}k-firmware: init
Date: Tue, 27 May 2025 06:01:44 +0000
Message-ID: <406698.c2911208695@nixpkgs.nixlore.dev>
In-Reply-To: <406698@nixpkgs.nixlore.dev>
References: <406698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406698#issuecomment-2911208695
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the intent of this package to be able to consume firmware updates quicker than linux-firmware pulls them (though in practice, it seems to pull them quite quickly, usually within a week)?

That's basically it. I have seen a couple differences from the base linux-firmware that basically come down to freshness.

FWIW, I do a lot of wireless for my dayjob, and a temporary divergence between linux-firmware and ath11k-firmware came up, and packaging it this way and adding it to hardware.firmware fixed a problem. (It's also mostly up for discussion as to whether this belongs in nixpkgs or an overlay, but getting the firmware builder up was the intent, so someone can easily overrideAttrs the source. In other words, if no one else finds this useful and this closes, that's okay, I can just make a repo that has an overlay.)
