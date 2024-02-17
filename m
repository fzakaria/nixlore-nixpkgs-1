From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sat, 17 Feb 2024 00:40:16 +0000
Message-ID: <275701.c1949537602@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1949537602
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a look at the PyLauncher stuff, not sure how useful it will be—`__PYVENV_LAUNCHER__` allows us to override the executable's location, but we can do that anyway with `argv0`.

In the virtualenv case, we do not know at time of wrapper construction what path we want to present, since Python needs to see the symlink (pointing to the wrapper) inside the virtualenv, rather than the wrapper itself.
