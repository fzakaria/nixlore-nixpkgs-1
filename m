From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claws-mail: plugins fail to load after update
Date: Sun, 03 Dec 2023 15:31:43 +0000
Message-ID: <271741.c1837517151@nixpkgs.nixlore.dev>
In-Reply-To: <271741@nixpkgs.nixlore.dev>
References: <271741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271741#issuecomment-1837517151
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, unless I'm mistaking something, this is the behavior with every Claws Mail update.

That's what I said.

> As the plugins are being built and stored as part of the claws-mail package, their location is within the nix store. Thus, when updating Claws Mail, the path to the plugins has also changed, e.g., from /nix/store/_OLD_-claws-mail-_OLD_/lib/claws-mail/plugins/FOO.so to /nix/store/_NEW_-claws-mail-_NEW_/lib/claws-mail/plugins/FOO.so.

I understood that.

> Please try reloading the plugins within Claws Mail - Configuration > Plugins... > Load - and report back if this solves the issue for you.

And that right there is my issue. That's not a longterm solution. That's an obvious but very temporary fix. Apart from the fact that a user would need to deal with this load error ever so often, on a bit more serious note essentially updating claws-mail doesn't update the plugins, despite them being installed. That means missing security fixes.

I created this bug report in order to come up with a solution where claws-mail would automatically use the plugins from the lib folder of its own installation and not save some absolute nix store paths to some old installation into the configuration. Maybe we could add a patch that makes claws-mail save relative paths in the configuration and then prepends its lib path for loading?
