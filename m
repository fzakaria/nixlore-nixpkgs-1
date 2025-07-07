From: "jerrygreen" <jerrygreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: no custom "port" option
Date: Mon, 07 Jul 2025 05:31:42 +0000
Message-ID: <422897.c3043527118@nixpkgs.nixlore.dev>
In-Reply-To: <422897@nixpkgs.nixlore.dev>
References: <422897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422897#issuecomment-3043527118
X-GitHub-Login: jerrygreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the reason why no such option exists is that very few people use it. In most setups you use a reverse proxy already (because you want to host multiple services behind it), so changing the port for a single virtual host does not make sense

I'm not talking about changing a virtual host, I'm talking about ditching nginx and changing the original port in a simpler way than nginx does it. In case of Nextcloud or PHP in overall it seems there's no such thing as «original port», because apparently it cannot work without something like nginx at all, because it cannot provide http application interface, does that mean Nextcloud is just statics? Strange it would be, because it has auth and stuff, file upload, some encryption etc, there has to be some server logic communicable via http. I don't quite understand how phpfpm works but apparently something has to be made on top as you say.

In most languages this is different, there is some http-server software built-in into the language, either in form of some standard library (language built-in), or third-party library. Isn't that how PHP works? It always requires something like nginx? Is Nextcloud just statics? How Nextcloud does all the programmatic non-static things?

> I'm sorry to say this, but NixOS might be the wrong solution for you then.

No. NixOS has a headless version which consumes probably 200mb of RAM in stock, which isn't a lot, and it gives you a way to declaratively describe your entire OS, – which is a very handy tool for every linux, for raspberries too. I love it.
