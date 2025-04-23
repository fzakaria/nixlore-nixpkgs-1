From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: wineWowPackages.stable consistently crashes on startup with Unhandled page fault
Date: Wed, 23 Apr 2025 09:36:29 +0000
Message-ID: <399714.c2823689499@nixpkgs.nixlore.dev>
In-Reply-To: <399714@nixpkgs.nixlore.dev>
References: <399714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399714#issuecomment-2823689499
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters I actually just created a PR with the patch from Wine 10.2: #401082. It fixes the issue with Wine for me. (I only tested wine-stable "wow" version).

Apparently the libexpat issue was a coincidence - looks like expat 2.7.0 introduced some crashes, which were fixed with upgrading to 2.7.1, so the real issue seems to be with binutils 2.44.
