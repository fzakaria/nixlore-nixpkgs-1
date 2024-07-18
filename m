From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chicken: 5.3.0 -> 5.4.0
Date: Thu, 18 Jul 2024 08:08:45 +0000
Message-ID: <328009.c2235890986@nixpkgs.nixlore.dev>
In-Reply-To: <328009@nixpkgs.nixlore.dev>
References: <328009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328009#issuecomment-2235890986
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dbus egg used backticks in the compiler options to grab `pkg-config` cflags; I think chicken 5.4 dropped support for them bc of the security patches?
https://github.com/ec1oud/dbus-egg/blob/c277d445332e7c14067b2c4852cf8760b0596600/dbus.egg#L8

I added an override that uses ~~awk~~ `substituteInPlace` to fix this
