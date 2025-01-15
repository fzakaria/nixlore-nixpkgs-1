From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typst: datetime.today() always return 1980-01-01
Date: Wed, 15 Jan 2025 20:54:08 +0000
Message-ID: <374125.c2593914498@nixpkgs.nixlore.dev>
In-Reply-To: <374125@nixpkgs.nixlore.dev>
References: <374125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374125#issuecomment-2593914498
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` is a build environment, so it sets `SOURCE_DATE_EPOCH` (thanks to @kanashimia for figuring that out). `typst` respects `SOURCE_DATE_EPOCH`, so the date is fixed. You can unset it if you want to, or you can use `nix shell`, which is not a build environment so it doesn’t set `SOURCE_DATE_EPOCH`.
