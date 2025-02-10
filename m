From: "YooLc" <YooLc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishu: fix broken symlink to libcurl.so
Date: Mon, 10 Feb 2025 01:47:38 +0000
Message-ID: <380267.c2646746854@nixpkgs.nixlore.dev>
In-Reply-To: <380267@nixpkgs.nixlore.dev>
References: <380267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380267#issuecomment-2646746854
X-GitHub-Login: YooLc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Update: I found that the latest `feishu` package (7.32.11) no longer contains `libcurl.so`, I think we can just delete the line that creates the symlink
> 
> Did you maybe even find a commit upstream where it was removed? That would make it crystal-clear.
> 
> But yeah, this sounds reasonable.

I bisected using the versions available on AUR (https://aur.archlinux.org/cgit/aur.git/log/?h=feishu-bin) or in nixpkgs (this file) and confirmed that version **6.5.11** (released on 2023‑07‑03) no longer includes `libcurl.so`, while version **6.1.12** (released on 2023‑05‑27) still does.

It's nearly a year and a half since the 6.5.11 release.
