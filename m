From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] separateDebugInfo: add symlinks to executable and source for debuginfod support
Date: Sun, 30 Mar 2025 17:44:24 +0000
Message-ID: <394674.c2764670589@nixpkgs.nixlore.dev>
In-Reply-To: <394674@nixpkgs.nixlore.dev>
References: <394674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394674#issuecomment-2764670589
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this only allows serving unpatched source. If source files are patched, debuginfod servers can only serve the unpatched source.
Alternatives:
- systematically copy the source after patchPhase to the $debug output (or another output)
- detect files modified during patch phase, and only copy those to the $debug output. Somewhat more complex.
