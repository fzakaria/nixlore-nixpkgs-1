From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: split includes to separate output
Date: Thu, 04 Jul 2024 18:34:07 +0000
Message-ID: <324400.c2209443405@nixpkgs.nixlore.dev>
In-Reply-To: <324400@nixpkgs.nixlore.dev>
References: <324400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324400#issuecomment-2209443405
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I haven't looked at the situation with `dmd` / `dmd-bootstrap` specifically. What I did here was to put the Phobos sources in a separate output, which means that programs still refer to those sources, but that is as far as the dependency chain goes, so no more references to LLVM / bootstrap LDC / etc from built programs. Maybe something like that is possible for dmd-bootstrap too, if we tweak its `dmd.conf`?
