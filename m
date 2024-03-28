From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 11:39:31 +0000
Message-ID: <287609.c2024978201@nixpkgs.nixlore.dev>
In-Reply-To: <287609@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#issuecomment-2024978201
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Qt 5 issue appears to be that the package built by luck before. It is getting both 10.12 and 11.0 SDK frameworks on master, but the 11.0 SDK frameworks were listed first in `NIX_CFLAGS_COMPILE`, so clang would find 11.0 SDK headers before 10.12 SDK headers. It was using the 10.12 Libsystem, which I’m surprised worked.
