From: "andy5995" <andy5995@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmw: 0.9.1 -> 0.9.4, canfigger: init at 0.3.0
Date: Thu, 07 Nov 2024 20:28:12 +0000
Message-ID: <319544.c2463150937@nixpkgs.nixlore.dev>
In-Reply-To: <319544@nixpkgs.nixlore.dev>
References: <319544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319544#issuecomment-2463150937
X-GitHub-Login: andy5995
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @iynaix . I released v0.9.3 yesterday. On Alpine Linux I needed to install `linux-headers` for btrfs cloning support. On all other linux distros I tested on, installing the headers wasn't necessary, and no changes were needed for the meson setup options. This is available only on Linux. If 'linux' isn't detected as the host system during meson setup, the checks for the headers will be skipped and cloning support won't be included.

 I added testing for building with lto so that flag could be added (if it isn't already) and everything should be just wonderful.

Changelog: https://github.com/theimpossibleastronaut/rmw/releases/tag/v0.9.3
