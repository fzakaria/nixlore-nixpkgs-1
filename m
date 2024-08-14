From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.32.02 -> 6.32.04
Date: Wed, 14 Aug 2024 19:51:13 +0000
Message-ID: <334647.c2289749292@nixpkgs.nixlore.dev>
In-Reply-To: <334647@nixpkgs.nixlore.dev>
References: <334647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334647#issuecomment-2289749292
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. This looks good. I usually advocate against use of `USE` flags (no pun intended). In practice, doing `root.override { enableRoofit = true; }` is not simpler in terms of cognitive load or more robust than `root.overrideAttrs (old: { cmakeFlags = old.cmakeFlags ++ [ "-Droofit=ON" ]; })`. Unless we plan to use those flags, let's get rid of them (e.g. enable by default).
