From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] separateDebugInfo: add symlinks to executable and source for debuginfod support
Date: Sat, 31 May 2025 21:22:20 +0000
Message-ID: <394674.c2925752880@nixpkgs.nixlore.dev>
In-Reply-To: <394674@nixpkgs.nixlore.dev>
References: <394674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394674#issuecomment-2925752880
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added logic to copy patched files to the debug output so that the debuginfod server can serve them.

the symlink to the source creates new references, and copying patched files might create more. This is thus incompatible with allowedReferences et at. I added some logic that disables these attributes but for the debug output only. this required structured attrs. With grep I determined that only a dozen derivations are affected in nixpkgs.

I also encountered issues with autopatchelfhook, see the commit message for the exact issue. I taught autopatchelfhook to ignore the debug output.
