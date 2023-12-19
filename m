From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Tue, 19 Dec 2023 20:03:04 +0000
Message-ID: <275484.r1789633991@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#pullrequestreview-1789633991
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... that's weird. Do you know why they recommend doing that per location instead of for the server, when http3 itself is enabled for the entire server? I could find it like that in an example on one of their pages, but without the explicit recommendation to actually do it that way yourself.

And imo the more correct solution to the duplicate header should be to have nginx strip it out from the proxied response, since nginx itself is the one providing the HTTP endpoint to the client (I assume it occurred because nginx added it in addition to the proxied server). That is, have `proxy_hide_header Alt-Svc;` before add_header.
