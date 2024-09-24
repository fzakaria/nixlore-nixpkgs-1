From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deviceTree.applyOverlays: rewrite in Python/libfdt
Date: Tue, 24 Sep 2024 10:36:51 +0000
Message-ID: <341883.c2370897601@nixpkgs.nixlore.dev>
In-Reply-To: <341883@nixpkgs.nixlore.dev>
References: <341883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341883#issuecomment-2370897601
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually intentional, because compatible matching in the old script was completely broken, it just happened to be broken in a way that made it work for your exact case. The root of the problem here is that `compatible` strings in overlays are treated as an "or", not "and", so an overlay with compatible strings `"xunlong,orangepi-5-plus", "rockchip,rk3588"` applies to any DT with compatible strings `"xunlong,orangepi-5-plus"` _or_ `"rockchip,rk3588"`. You want to remove the `"rockchip,rk3588"` compatible.
