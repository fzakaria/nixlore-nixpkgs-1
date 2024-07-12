From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fcgiwrap: require explicit owner for UNIX sockets
Date: Fri, 12 Jul 2024 17:01:14 +0000
Message-ID: <326315.c2225974644@nixpkgs.nixlore.dev>
In-Reply-To: <326315@nixpkgs.nixlore.dev>
References: <326315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326315#issuecomment-2225974644
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a unsatifactory solution since the user has to add redundant entries in a lot of cases. Should probably fall back from `socket.user` to `process.user` if the former is `null` and only fail if both are `null`?
