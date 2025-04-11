From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxGTK depends on deprecated libsoup 2
Date: Fri, 11 Apr 2025 22:24:59 +0000
Message-ID: <369710.c2798109793@nixpkgs.nixlore.dev>
In-Reply-To: <369710@nixpkgs.nixlore.dev>
References: <369710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369710#issuecomment-2798109793
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking libnice+gupnp+wxpython+wxwidgets in https://github.com/NixOS/nixpkgs/compare/master...LordGrimmauld:nixpkgs:gupnp-igd_1_6

This brings down the number of programs with a shared dependency on both libsoups to 218. 45 of those are the remaining gupnp-1.4 (33 of *those* are farstream).

288 things total would depend on `libsoup_2_4`.
88 of those would be `webkitgtk_4_0` in leaf packages only (very limited breakage and could be fixed individually. There'd be literally nothing left in the stack).
45 are gupnp. The only other chnunks are libmateweather (41) and ostree (28), everything else is leaves too.
