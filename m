From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsm: starting apps with uwsm have random paths added
Date: Mon, 25 Nov 2024 04:19:17 +0000
Message-ID: <358805.c2496714159@nixpkgs.nixlore.dev>
In-Reply-To: <358805@nixpkgs.nixlore.dev>
References: <358805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358805#issuecomment-2496714159
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's because we are wrapping uwsm with bash and other packages, else it won't work because it won't find the dependencies at runtime (it's just a python script). https://github.com/NixOS/nixpkgs/blob/23e89b7da85c3640bbc2173fe04f4bd114342367/pkgs/by-name/uw/uwsm/package.nix#L66-L83

This however, leaks the dependencies to any of it's subprocesses/processes launched with it.

To be honest I really don't like the wrapping approach, but here's the fix anyway https://github.com/NixOS/nixpkgs/pull/358883
