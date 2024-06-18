From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: add commandLineArgs
Date: Tue, 18 Jun 2024 08:33:30 +0000
Message-ID: <319539.c2175525104@nixpkgs.nixlore.dev>
In-Reply-To: <319539@nixpkgs.nixlore.dev>
References: <319539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319539#issuecomment-2175525104
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really follow how electron behaves on different platforms these days. I find it odd that the same electron binary needs different GPU configurations depending on the (JS) application it is running. Also, while this is an easy change to make, undoing it in the future will be a break for anyone relying on it.

That said, did you realise that the line above your change already sets `--ozone-platform=wayland` under some conditions? I'd find it confusing if I were to override it with something like:

```nix
electron.override {
  commandLineArgs = ["a" "b" "c"];
}
```

and suddenly my `ps aux | grep electron` shows that `--ozone-platform=wayland` is also set. For Nix newbies, this may be quite unexpected behaviour.
