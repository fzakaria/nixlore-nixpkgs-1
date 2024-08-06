From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: add keep_libc flag
Date: Tue, 06 Aug 2024 01:40:58 +0000
Message-ID: <332617.c2270202174@nixpkgs.nixlore.dev>
In-Reply-To: <332617@nixpkgs.nixlore.dev>
References: <332617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332617#issuecomment-2270202174
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break systemd initrd, which relies on leaving `glibc` in the rpath of binaries that had it before the autoPatchelfHook (actually, I think it also breaks scripted initrd).
