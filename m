From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins: Why was pycharm-community removed from all the plugins in plugins.json?
Date: Sat, 31 May 2025 19:29:27 +0000
Message-ID: <412715.c2925635590@nixpkgs.nixlore.dev>
In-Reply-To: <412715@nixpkgs.nixlore.dev>
References: <412715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412715#issuecomment-2925635590
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it seems PyCharm is still open source, just the plugins of the paid plan aren't:

> We're fully committed to open-source – the core PyCharm code remains available on GitHub as before, and we’ll keep updating it regularly. We’ll provide a convenient way to build PyCharm from sources via GitHub Actions.

This would mean that we *can* probably just asume that any PyCharm plugin will just work. 
We should 
- rename `pycharm-professional` to `pycharm`, but keeping `pycharm-professional` as a deprecated alias for `pycharm`.
- deprecate `pycharm-community`
- rename `pycharm-community-src` to `pycharm-src`, keeping the deprecated alias.

Then we change the upgrade script to treat any PyCharm the same.

I'm not sure if introducing these breaking changes would mean it couldn't get backported (@leona-ya), even if we still allow them and just warn about deprecation.
