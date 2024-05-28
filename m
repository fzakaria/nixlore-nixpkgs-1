From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Tue, 28 May 2024 15:45:31 +0000
Message-ID: <295155.c2135578717@nixpkgs.nixlore.dev>
In-Reply-To: <295155@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#issuecomment-2135578717
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds, I've managed to do the distinction by using `stdenv.buildPlatform == stdenv.targetPlatform` on `pkgs/by-name/ha/hare/hook.nix` --- there were some `binutils` errors when using `hostPlatform`. However, even on native builds, the hare binary would need to be wrapped for the `-q` and `-R` flags --- quieter logs and release mode respectively.

I think is better to wait for the answer of the backporting managers, since the hare binary would have to be wrapped either way.
