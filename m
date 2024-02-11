From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 11 Feb 2024 02:06:56 +0000
Message-ID: <275701.c1937394067@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1937394067
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging through the Python code, it looks like there is actually some logic to set `real_executable` from `_NSGetExecutablePath()` on Darwin (`getpath.c`). I think this might be what is breaking things with `--inherit-argv0`, since this should return the real unwrapped executable path.
