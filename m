From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfdt: Rename the package to pylibfdt
Date: Mon, 07 Jul 2025 19:18:53 +0000
Message-ID: <420985.c3046276989@nixpkgs.nixlore.dev>
In-Reply-To: <420985@nixpkgs.nixlore.dev>
References: <420985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420985#issuecomment-3046276989
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so, the root of the problem is that `python312Packages.libfdt` builds a `pylibfdt` for Python 3.12, but Meson uses the Python that it was built with to execute the Python tests, which, these days, is Python 3.13.
