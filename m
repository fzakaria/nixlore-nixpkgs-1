From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Sun, 10 Dec 2023 04:08:56 +0000
Message-ID: <272967.c1848852049@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1848852049
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the bug report. It looks like the default `(gerbil-home)` is wrong in `src/gerbil/compiler/driver.ss` and we should be using whatever `(path-expand "~~")` expands to, which looks like it works.

@vyzo any suggestion?
