From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Mon, 04 Dec 2023 11:06:25 +0000
Message-ID: <269726.r1762117105@nixpkgs.nixlore.dev>
In-Reply-To: <269726@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#pullrequestreview-1762117105
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If you have included tests, they also need to be specified in the package's `passthru.tests` attribute. 

Also, Flood [requires](https://github.com/jesec/flood/blob/5a0d2bec844fe5f2163588b308158179d23b6d87/Dockerfile#L39) `mediainfo` to be present on runtime. However, I'm not sure how to properly handle this: you can try to find the call to it in the source code and patch it out there (or wrap the executable with `PATH`), or just add it to `Path=` in the systemd service.

Lastly, we probably should add asserts so that only one type of connection is specified at once, i.e. only rtorrent is allowed, not rtorrent **and** deluge etc. This can also be solved by adding an `enable` flag on each of these.
