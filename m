From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: no custom "port" option
Date: Sun, 06 Jul 2025 17:21:34 +0000
Message-ID: <422897.c3042243502@nixpkgs.nixlore.dev>
In-Reply-To: <422897@nixpkgs.nixlore.dev>
References: <422897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422897#issuecomment-3042243502
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> getting rid of nginx

You will always need something for PHP to work. Either nginx with php-fpm, apache with mod_php or php-fpm. There currently are no other ways and I don't see NixOS in the responsibility of changing that. See https://github.com/nextcloud/server/issues/36290 for some ideas, the mostly likely one would be frankenphp since it is an official project of the PHP foundation by now.

> But wouldn't you agree also that ideally it should be simpler

I think the reason why no such option exists is that very few people use it. In most setups you use a reverse proxy already (because you want to host multiple services behind it), so changing the port for a single virtual host does not make sense. IMO changing ports makes sense for services hosted behind the reverse proxy, in case there are services with conflicting default ports.

> And why we need a name at all

It's just the hostname used by Nextcloud which is automatically setup in nginx.

> It all feels like some over-complication for a person who just wants to set some media server for his raspberry pi

I'm sorry to say this, but NixOS might be the wrong solution for you then.

> Are there any special capabilities nginx is doing

Yeah it talks FastCGI which is needed for php-fpm. You cannot expose php-fpm directly and send HTTP requests to it.

> Even if there are reasons why nginx is there, are all those reasons actually valid for all cases to make this the default

It's not like it's there just for some optional stuff or because we simply can.
