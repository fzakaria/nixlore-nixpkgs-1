From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Thu, 04 Jul 2024 09:07:47 +0000
Message-ID: <322641.c2208481987@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641#issuecomment-2208481987
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I don't see `pipefail` enabled in that `buildCommand`. Where are you getting `pipefail` from there?

I think it’s [default with the `stdenv` builder.](https://github.com/NixOS/nixpkgs/blob/3e6461ff2de9badd8eb67a2e07b5747585544efd/pkgs/stdenv/generic/setup.sh#L5)

> Also, I see no such behavior from Xcode 15.1.

Me neither. I guess this is either consistent luck (the situation is inherently racy), or between the versions things got split in `xcodebuild` from one `printf` for both lines to one per line or something like that.
