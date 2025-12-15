From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] v4l-utils: 1.24.1 -> 1.30.1 (and thereby drop edid-decode)
Date: Mon, 15 Dec 2025 13:19:09 +0000
Message-ID: <419046.c3655609228@nixpkgs.nixlore.dev>
In-Reply-To: <419046@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046#issuecomment-3655609228
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not had much luck getting this build trimmed down for cross-platform tools. There's a lot happening in that repo and no clean way to extract just `edid-decode` et al with the time I have right now.

In case anyone else sees this and would like to continue that work, dropping `librt` was quite trivial. This moved into glibc with version 2.34 so the additional library is no longer needed. This can be removed from the `v4l-utils` build with this patch: https://gist.github.com/kimburgess/682dc27b78e93a6d247cdd875e0db5ec.
