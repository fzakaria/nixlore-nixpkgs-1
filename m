From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: add options for ports and openFirewall
Date: Sat, 28 Sep 2024 17:27:44 +0000
Message-ID: <344586.c2380841462@nixpkgs.nixlore.dev>
In-Reply-To: <344586@nixpkgs.nixlore.dev>
References: <344586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344586#issuecomment-2380841462
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping @emilylange.

This PR is definitely well done, and I can see the use-case for it. That being said, I'm not the target audience for it as I prefer to work directly with fw rules, especially due to specific interfaces.

Some feedback I'd give is similar to @emilylange's in that http/3 requires udp open on 443. So instead of having two options being http and https, then perhaps have the two options be tcpports and udpports. Especially since caddy can have extensions that handle more than just http/s.

I'm not sure that this should be blocked because the pattern doesn't exist in apache-httpd or nginx, but rather I think if a pattern is introduced then we should consider what the implications are for the others as we don't want to create something that works for caddy but not the others.

While I wouldn't use these settings, I do understand that there are multiple valid ways to manage systems and "my" way isn't the only way (or even the "best" way).

I'd prefer if this became more generic, and that perhaps nginx & httpd module maintainers were looped in to see if this could work for them too, but I won't block on it.

Apologies everyone for the novel, but hopefully it's been helpful and not at all yakshaving.
