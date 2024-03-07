From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hoogle: add extraOptions
Date: Thu, 07 Mar 2024 22:46:21 +0000
Message-ID: <293950.c1984696724@nixpkgs.nixlore.dev>
In-Reply-To: <293950@nixpkgs.nixlore.dev>
References: <293950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293950#issuecomment-1984696724
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `lib.strings.escapeShellArgs` works here because user may want to specify options like `[ "--opt A" ]`.
If we escape the argument, the `--opt A` will become `'--opt A'` instead of `--opt A`, which doesn't work here.

I think many other packages are using concatStringsSep because of this reason. So I just follow the convention.
