From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: no custom "port" option
Date: Sun, 06 Jul 2025 17:27:09 +0000
Message-ID: <422897.c3042264893@nixpkgs.nixlore.dev>
In-Reply-To: <422897@nixpkgs.nixlore.dev>
References: <422897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422897#issuecomment-3042264893
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the reason why no such option exists is that very few people use it. In most setups you use a reverse proxy already (because you want to host multiple services behind it), so changing the port for a single virtual host does not make sense. IMO changing ports makes sense for services hosted behind the reverse proxy, in case there are services with conflicting default ports.

fwiw even if there'd be more demand, I'd still consider it problematic: first, it's ambiguous whether `port` is for phpfpm or nginx. Second, piling wrapper options on top of each other is very prone to lead to very leaky abstractions.
