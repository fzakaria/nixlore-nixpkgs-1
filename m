From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] kodi: fix build with Python 3.12
Date: Fri, 05 Jul 2024 06:48:30 +0000
Message-ID: <324669.c2210291182@nixpkgs.nixlore.dev>
In-Reply-To: <324669@nixpkgs.nixlore.dev>
References: <324669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324669#issuecomment-2210291182
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It tries to detect the Python library directory here: https://github.com/xbmc/xbmc/blob/master/cmake/scripts/linux/Install.cmake#L202-L203

And then tries to install stuff to it here: https://github.com/xbmc/xbmc/blob/master/cmake/scripts/linux/Install.cmake#L208-L209

The code in 21.0 actually uses `distutils`, which is gone from Python 3.12, and `sysconfig` returns a full path, not a prefix relative path, so we can't rely on that either, so I just removed the autodetection and pass in the right path as a CMake flag.
