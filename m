From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix build on x86_64-darwin
Date: Mon, 12 Aug 2024 06:45:51 +0000
Message-ID: <333985.c2283217480@nixpkgs.nixlore.dev>
In-Reply-To: <333985@nixpkgs.nixlore.dev>
References: <333985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333985#issuecomment-2283217480
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so after the clang change this cmake part detection doesn't suffice anymore, apparently
```cmake
check_symbol_exists(__rdtsc "intrin.h" HAVE_RDTSC)
```

Anyway, thanks.  This does look good; I see no need for delaying.

Have you notified upstream somehow?  At a glance we could file https://bitbucket.org/multicoreware/x265_git/issues
