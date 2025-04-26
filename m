From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Sat, 26 Apr 2025 23:38:49 +0000
Message-ID: <356477.c2832785969@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2832785969
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it could be fixed by moving the default value of supportedLocales to the module implementation

Thanks for the feedback, I think this approach could work too. But one advantage of the current `extraLocales` implementation is that you don't have to include the trailing `/UTF8`, which makes it consistent with the other locale options.

It's also more backwards-compatible. If we change the way `supportedLocales` behave it might break on users who rely on the fact that it overwrites everything.

I think the change I'm proposing is incredibly simple and minimally-scoped (essentially 1 small new option + 1 line change), so I would like to hear if you have any specific concerns about it.
