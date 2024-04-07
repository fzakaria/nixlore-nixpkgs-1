From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fileSystems: add enable option
Date: Sun, 07 Apr 2024 12:00:44 +0000
Message-ID: <301915.c2041446305@nixpkgs.nixlore.dev>
In-Reply-To: <301915@nixpkgs.nixlore.dev>
References: <301915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301915#issuecomment-2041446305
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would probably be better to filter the attrs out in the option's `apply` function, so that this implicitly works on all modules consuming the `fileSystems` config, rather than having to modify each one with `enable` checks. (Though, also, all modules should probably be using `config.system.build.fileSystems` rather than `config.fileSystems`?)

That said, I'm hesitant about this because I don't particularly see the use case or motivation. Most modules with and `enable` option require the user to explicitly set it to true for the thing to work. There are exceptions to this, but that's not particularly common and it's usually for good reason.
