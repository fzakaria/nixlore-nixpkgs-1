From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm-qt: no icons shown
Date: Thu, 02 May 2024 21:59:35 +0000
Message-ID: <306741.c2091815872@nixpkgs.nixlore.dev>
In-Reply-To: <306741@nixpkgs.nixlore.dev>
References: <306741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306741#issuecomment-2091815872
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should also be noted that the program runs slow because it keeps trying (and failing) to load the icons. This can be seen by running `strace pcmanfm-qt` as it shows a lot of `access("...", F_OK) = -1 ENOENT (No such file or directory)` messages.

However, when I launch pcmanfm-qt from my app launcher (albert) the icons show up normally and everything works fine.
To be more precise I'm using an older version of albert (0.22.17) as it's currently broken from a recent update ([more details here](https://github.com/NixOS/nixpkgs/issues/305081)).
