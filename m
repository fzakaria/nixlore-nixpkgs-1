From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Mon, 16 Sep 2024 12:45:09 +0000
Message-ID: <318210.c2352819185@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2352819185
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason `mscore`, `nix-shell -p mscore` etc. do not load `libMuseSamplerCoreLib.so` is that the latter contains a shady function `checkWhoCallsMe` that prevents this library from loading when the calling process name (`argv[0]`) does not end with `/mscore` or `/MuseScore-4`. When you run MuseScore in the console from PATH, the process name is simply `mscore` (without `/`), and the library declines to load. Similarly when you open a new score from MuseScore, it launches another instance of the program with the name `/nix/store/*-musescore-*/bin/.mscore-wrapped` which also does not end with `/mscore`.

Wow, thank you so much for the debugging efforts you did! I'm available to do some testing if you need any.
