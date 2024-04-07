From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fileSystems: add enable option
Date: Sun, 07 Apr 2024 21:38:55 +0000
Message-ID: <301915.c2041617376@nixpkgs.nixlore.dev>
In-Reply-To: <301915@nixpkgs.nixlore.dev>
References: <301915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301915#issuecomment-2041617376
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would probably be better to filter the attrs out in the option's `apply` function, so that this implicitly works on all modules consuming the `fileSystems` config, rather than having to modify each one with `enable` checks. (Though, also, all modules should probably be using `config.system.build.fileSystems` rather than `config.fileSystems`?)

Thanks, that definitely makes the changes cleaner

> That said, I'm hesitant about this because I don't particularly see the use case or motivation. Most modules with and `enable` option require the user to explicitly set it to true for the thing to work. There are exceptions to this, but that's not particularly common and it's usually for good reason.

There are a few existing examples in nixpkgs I can think of that use this pattern, the main one I can think of being `systemd.services` (https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=systemd.services.%3Cname%3E.enable).
