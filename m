From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Sat, 12 Jul 2025 01:20:00 +0000
Message-ID: <397333.c3064465435@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-3064465435
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the reason it doesn't affect Arch is because they pass `--destdir` to the `meson install` as their package location is different than the install location. This means that the file is written to the package and only gets installed globally when writing the package. So basically Arch is ok with having a file written to `/etc` as long as it happens at install time not build time (which is pretty common for most distros).
