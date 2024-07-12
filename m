From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fcgiwrap: require explicit owner for UNIX sockets
Date: Fri, 12 Jul 2024 17:12:58 +0000
Message-ID: <326315.c2225993296@nixpkgs.nixlore.dev>
In-Reply-To: <326315@nixpkgs.nixlore.dev>
References: <326315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326315#issuecomment-2225993296
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting sternenseemann (2024-07-12 19:01:37)
> Seems like a unsatifactory solution since the user has to add
> redundant entries in a lot of cases. Should probably fall back from
> `socket.user` to `process.user` if the former is `null` and only
> fail if both are `null`?

The process and socket users are different ones in most use cases.
The former is typically some state data owner,
while the latter is usually a web server like nginx.

It makes sense to leave the process user undefined for stateless and
permission-less scripts for example.
It would make less sense for the socket user on the other hand.
