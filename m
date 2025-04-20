From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qmmp: 2.1.8 -> 2.2.5, move to by-name
Date: Sun, 20 Apr 2025 22:58:45 +0000
Message-ID: <397854.c2817377703@nixpkgs.nixlore.dev>
In-Reply-To: <397854@nixpkgs.nixlore.dev>
References: <397854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397854#issuecomment-2817377703
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >   * We can probably avoid rebuilding soxr by using similar tricks as found in `git grep -- "-D.*getDev .*include"`.
> 
> Which part? I tried, but it didn't work.

The part(s) where the path to a (working) include dir gets passed in cmakeFlags?

Anyway, I found the root cause being a combination of Nixpkgs using multiple-outputs, soxr not using GNUInstallDirs and soxr.pc not using `includedir=` variable (which the Nixpkgs setup hook handles). In total, that results in soxr.pc containing a bad include directory path.

Fix here: https://github.com/NixOS/nixpkgs/pull/400411
