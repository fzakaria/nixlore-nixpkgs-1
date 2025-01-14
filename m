From: "igo95862" <igo95862@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Tue, 14 Jan 2025 19:10:46 +0000
Message-ID: <373790.c2590905881@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2590905881
X-GitHub-Login: igo95862
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `scdoc` to `nativeBuildInputs` does cause meson to attempt to generate the man pages, but it fails :(
> It's complaining that there is no `jinja2` module... despite the fact that it's able to successfully use `jinja2` when building the main app.

Very strange. It seems to be using same python between `jinja2_run.py` and `man_generator.py`.

Maybe it has something to do with `nativeBuildInputs` vs `dependencies`.
