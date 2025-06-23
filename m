From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Mon, 23 Jun 2025 06:45:04 +0000
Message-ID: <418688.c2995141435@nixpkgs.nixlore.dev>
In-Reply-To: <418688@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#issuecomment-2995141435
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks fine to me. Symlinking whole "${root}/lib" feels a bit hacky, but I don't see any obvious practical issue with doing that.

Thanks for the review! The solution will be cleaner in ROOT 6.38, where I'll make sure that the `CMAKE_INSTALL_PYTHONDIR` can be separate from the `CMAKE_INSTALL_LIBDIR`. Right now, it's not possible because of the hardcoded rpaths that the ROOT build system sets. See also:
  * https://github.com/root-project/root/pull/18969
