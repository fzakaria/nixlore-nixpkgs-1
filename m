From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r: 1.8.0 -> 2.3.1
Date: Tue, 16 Jan 2024 15:57:19 +0000
Message-ID: <277934.c1894032811@nixpkgs.nixlore.dev>
In-Reply-To: <277934@nixpkgs.nixlore.dev>
References: <277934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277934#issuecomment-1894032811
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, building a revision already in master just doesn't work because "nothing to build".

---

The reasons for the various build failures after the rebase are:
  - most python things, `corrscope`, `ffsubsync`: random python deps seem to be missing,
  - `ffmpeg`: `libvmaf >= 1.5.2 not found using pkg-config`
  - `fairseq`: fails some unit test with a logic bug
  - everything else: one of the above was a dependency so the build wasn't even tried.
