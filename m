From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.plugins.addPlugins fail with error: Jetbrains IDEs with build 241.17890.1 are not in nixpkgs. Try update_plugins.py with --with-build
Date: Wed, 18 Dec 2024 10:59:09 +0000
Message-ID: <366062.c2551016008@nixpkgs.nixlore.dev>
In-Reply-To: <366062@nixpkgs.nixlore.dev>
References: <366062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366062#issuecomment-2551016008
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue in the plugin updater script, it doesn't account for source-built versions. The source-built versions were not yet updated in the NixOS 24.11 channel but the `plugins.json` was, so now the information for plugins for those builds is lost.

To solve your issue immediately use `idea-community-bin` instead of `idea-community`.

In the short term this might be solved via https://github.com/NixOS/nixpkgs/pull/360031, but I have not checked if the new build version is actually in the plugins.json and but I'm not sure there is a backport planned for this yet, maybe we should do one.

Long-term and to properly support using plugins with source versions we must make sure the plugin updater takes source versions of the IDEs into account.

cc @leona-ya
