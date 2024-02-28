From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxml: init at 0.20.3
Date: Wed, 28 Feb 2024 11:58:17 +0000
Message-ID: <292024.c1968829976@nixpkgs.nixlore.dev>
In-Reply-To: <292024@nixpkgs.nixlore.dev>
References: <292024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292024#issuecomment-1968829976
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the correct way to set the /include path? As I have said before, Planify v4.5 won't compile because it couldnt find <gxml/gxml.h>. Manually moving it to /include/gxml/gxml.h from /include/gxml-0.20/gxml/gxml.h fixes it, but doesn't seem like the correct way

You would typically use some build system like Meson, which will set the compiler flags properly for your. If you are using compiler directly, you would do something like  `cc foo.c $(pkg-config gxml-0.20 --cflags --libs)`.

> Could you explain further with your review about env attributes and __structuredAttrs? And which lines specifically are you talking about

All environment variables (in this case, the attributes starting with `PKG_CONFIG_`) should go inside the `env` attribute. But you do not actually need any of those here so you can just drop them.
