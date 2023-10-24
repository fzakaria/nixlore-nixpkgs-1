From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Tue, 24 Oct 2023 09:38:23 +0000
Message-ID: <262789.rc1369885911@nixpkgs.nixlore.dev>
In-Reply-To: <262789.rc1368719780@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.rc1368719780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1369885911
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch b/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch

I don't think that it's necessary any more. AFAIK, the paths it patches are all looked up from `$FLUTTER_ROOT`.

I've added `--set FLUTTER_ALREADY_LOCKED true` to the launch wrapper to prevent writing to the immutable lockfile. With this, everything seems to work as expected.
