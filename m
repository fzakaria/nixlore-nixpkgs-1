From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Mon, 16 Sep 2024 05:46:48 +0000
Message-ID: <318210.c2352058756@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2352058756
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason `mscore`, `nix-shell -p mscore` etc. do not load `libMuseSamplerCoreLib.so` is that the latter contains a shady function `checkWhoCallsMe` that prevents this library from loading when the calling process name (`argv[0]`) does not end with `/mscore` or `/MuseScore-4`. When you run MuseScore in the console from PATH, the process name is simply `mscore` (without `/`), and the library declines to load. Similarly when you open a new score from MuseScore, it launches another instance of the program with the name `/nix/store/*-musescore-*/bin/.mscore-wrapped` which also does not end with `/mscore`.

...what the f. Amazing job figuring that out! (And also thanks for the MuseSounds nixpkgs PR 😁 🎉 🎉 )
