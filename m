From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple libXNVCtrl in system after update
Date: Wed, 12 Jun 2024 09:44:05 +0000
Message-ID: <319167.c2162574252@nixpkgs.nixlore.dev>
In-Reply-To: <319167@nixpkgs.nixlore.dev>
References: <319167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319167#issuecomment-2162574252
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using mangohud from Home-manager module.

OK, that would be why, then.  I'm not sure why the top level `libXNVCtrl` is that version in particular.  I don't think anything needs fixing in `nixpkgs`, for the reasons discussed/mentioned in https://github.com/NixOS/nixpkgs/pull/318092, https://github.com/NixOS/nixpkgs/pull/318092#pullrequestreview-2105412242, https://github.com/NixOS/nixpkgs/issues/314289#issuecomment-2144037037, and https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1613495768.  If you experience any unexpected behaviour with MangoHUD, then we would want to rule out the `RPATH` change from #318092 as a possible cause.

To reiterate, `libXNVCtrl-390.157` is only visible to `mangohud` on your system.  It cannot cause problems for anything else, because nothing else will see it.
