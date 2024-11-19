From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.defaultTypeMerge: refactor functor.{payload,wrapped} merging
Date: Tue, 19 Nov 2024 08:29:07 +0000
Message-ID: <350906.c2485020847@nixpkgs.nixlore.dev>
In-Reply-To: <350906@nixpkgs.nixlore.dev>
References: <350906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350906#issuecomment-2485020847
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Just pushed all the updates we made.
I am wondering: Since we now decided that `wrapped` + `payload` is an error. This means `attrsWith` and the resulting types `attrsOf` and `layzAttrsOf` must use `payload` exlucsively. This could potentially break downstream code that relies on `functor.wrapped`

So maybe we should add a warning instead of a hard failure?
