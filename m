From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312: 3.12.3 -> 3.12.4
Date: Sat, 15 Jun 2024 08:06:38 +0000
Message-ID: <317935.c2169196200@nixpkgs.nixlore.dev>
In-Reply-To: <317935@nixpkgs.nixlore.dev>
References: <317935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317935#issuecomment-2169196200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the 24.05 backport was merged too soon.  We'd now be getting this in `nixos-24.05` before `nixos-unstable`, but that's not great, as experience shows that even patch-level bumps of python break things commonly.  (fortunately 3.12 is not the default python version at least)

- [x] The first regression we see now is [sphinx](https://hydra.nixos.org/build/263315767) (checked locally that the python bump itself triggered that).
