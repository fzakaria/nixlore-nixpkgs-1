From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins: Why was pycharm-community removed from all the plugins in plugins.json?
Date: Sat, 31 May 2025 17:52:40 +0000
Message-ID: <412715.c2925510557@nixpkgs.nixlore.dev>
In-Reply-To: <412715@nixpkgs.nixlore.dev>
References: <412715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412715#issuecomment-2925510557
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that running the plugin upgrade script removes PyCharm Community.

It seems that Jetbrains has removed compatibility info about PyCharm Community from the API (`https://plugins.jetbrains.com/api/plugins/{plugin}/compatible-products` does not contain it anymore for any plugin).

Jetbrains has [ended development of PyCharm Community](https://www.jetbrains.com/pycharm/download/?section=linux#faq), and that is probably why.

Someone would probably need to rewrite how plugins are fetched to address this. It should still be possible to figure out what plugins are compatible with PyCharm Community, my plugin flake is seemingly still able to update plugins for Community, but I must admit I already forgot again the details of how the Marketplace API works :)

However I'm not really sure it's worth rewriting the plugin script for this, since the IDE is discontinued anyway.
As a crutch it might be easy & fine to just asume any PyCharm (Professional) plugin also work with Community, even it it probably won't
