From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce: fix native-image standalone usage by wrapping Nix env variables
Date: Sun, 27 Oct 2024 12:25:12 +0000
Message-ID: <351494.c2439995151@nixpkgs.nixlore.dev>
In-Reply-To: <351494@nixpkgs.nixlore.dev>
References: <351494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351494#issuecomment-2439995151
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force pushed a few fixes:
- Remove the older `buildGraalvmNativeImage` workaround
- Export some additional environment variables, e.g.: `LOCALE_ARCHIVE` otherwise things like `babashka` would have regressed again: https://github.com/NixOS/nixpkgs/issues/283953
