From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] v4l-utils: 1.24.1 -> 1.30.1 (and thereby drop edid-decode)
Date: Sun, 22 Jun 2025 18:08:46 +0000
Message-ID: <419046.c2994355048@nixpkgs.nixlore.dev>
In-Reply-To: <419046@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046#issuecomment-2994355048
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't look like from the mentioned commit that this is an official replacement to `edid-decode`, sounds like vendor-ing instead. The original package didn't have dependencies, which might be better for packages that need it without v4l2-utils and its dependencies.

The [`edid-decode` source repository has been abandoned](https://git.linuxtv.org/edid-decode.git/commit/?id=cd4bba870bee3775d2bc811d1089fb3206437176), and `v4l-utils` in its current release has already received [numerous patches for `edid-decode`](https://git.linuxtv.org/v4l-utils.git/log/utils/edid-decode?id=b8c26bb16d7589b0593ebb79a423e704c96d9d1d).  So I guess we have no choice but to use the version from `v4l-utils`.  We might add another build option `withEdidDecodeOnly` or likewise that avoids building other programs besides `edid-decode`, or removes unneeded files from the output.  I'm not sure if that's worth the effort, but I can prepare and add a patch to the branch if it is.
