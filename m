From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claws-mail: plugins fail to load after update
Date: Sun, 03 Dec 2023 10:10:25 +0000
Message-ID: <271741.c1837432226@nixpkgs.nixlore.dev>
In-Reply-To: <271741@nixpkgs.nixlore.dev>
References: <271741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271741#issuecomment-1837432226
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your bug report.

Unfortunately, unless I'm mistaking something, this is the behavior with every Claws Mail update. As the plugins are being built and stored as part of the `claws-mail` package, their location is within the nix store. Thus, when updating Claws Mail, the path to the plugins has also changed, e.g., from `/nix/store/_OLD_-claws-mail-_OLD_/lib/claws-mail/plugins/FOO.so` to `/nix/store/_NEW_-claws-mail-_NEW_/lib/claws-mail/plugins/FOO.so`.

Please try reloading the plugins within Claws Mail - _Configuration > Plugins... > Load_ - and report back if this solves the issue for you.
