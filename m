From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msieve: unbreak on GCC 14
Date: Thu, 27 Mar 2025 08:59:40 +0000
Message-ID: <392185.r2720399772@nixpkgs.nixlore.dev>
In-Reply-To: <392185@nixpkgs.nixlore.dev>
References: <392185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392185#pullrequestreview-2720399772
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Their code looks fragile, at a glance, as you have:
```
./include/util.h:       #define gzFile   FILE
./zlib/zlib.h:typedef struct gzFile_s *gzFile;    /* semi-opaque gzip file descriptor */
```

But I believe this patch is a step in a good direction (and fixes the build, too).

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
