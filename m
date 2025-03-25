From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frigate: don't make nginx required
Date: Tue, 25 Mar 2025 01:38:48 +0000
Message-ID: <392929.c2749818108@nixpkgs.nixlore.dev>
In-Reply-To: <392929@nixpkgs.nixlore.dev>
References: <392929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392929#issuecomment-2749818108
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not going to happen. Frigate directly depends on [various nginx modules](https://github.com/blakeblackshear/frigate/blob/cea210d8004845d609c549cb65f38c4e874efc0f/docker/main/build_nginx.sh#L6-L9) for providing parts of its functionality.

The primary things are the session management (secure-token) and the video streaming (vod).

The best you can do is put it into a nixos container and reverse proxy it from there.
