From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Tue, 19 Dec 2023 21:40:18 +0000
Message-ID: <275484.c1863510136@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#issuecomment-1863510136
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you point to where it says that you should not put the header directly in the server block? I'm not seeing it.

According to my personal experience for simple sites you can specify the header and in the http block. But for more complex sites it is better to specify separately in each block of `location`. For example, if one of the blocks has a different header, then in any case you will have to add the `Alt-Svc` header, because headers from the `http` block will be ignored.
