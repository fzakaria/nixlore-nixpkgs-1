From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeatmydata: patch out LFS64 usage
Date: Mon, 13 May 2024 08:01:21 +0000
Message-ID: <292654.c2106903046@nixpkgs.nixlore.dev>
In-Reply-To: <292654@nixpkgs.nixlore.dev>
References: <292654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292654#issuecomment-2106903046
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report — it looks like the Alpine patch doesn't do the right thing on Glibc.  (Which makes sense, because they don't care about that.)  I've sent https://github.com/stewartsmith/libeatmydata/pull/36, which I think is a more correct fix, upstream.  In the meantime, we can revert this, since the musl upgrade [still isn't done](https://github.com/NixOS/nixpkgs/pull/229439).
