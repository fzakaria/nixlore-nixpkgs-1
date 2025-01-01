From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.nbmake
Date: Wed, 01 Jan 2025 10:45:53 +0000
Message-ID: <369767.c2566953515@nixpkgs.nixlore.dev>
In-Reply-To: <369767@nixpkgs.nixlore.dev>
References: <369767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369767#issuecomment-2566953515
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's an upstream issue.

> zmq.error.ZMQError: Address already in use (addr='tcp://127.0.0.1:48717')

They use ports > 32k, which are also used for [outgoing TCP streams](https://en.wikipedia.org/wiki/Ephemeral_port).
