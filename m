From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: ventoy - `ventoy-gui` doesn't run
Date: Mon, 11 Nov 2024 08:33:43 +0000
Message-ID: <332703.c2467533117@nixpkgs.nixlore.dev>
In-Reply-To: <332703@nixpkgs.nixlore.dev>
References: <332703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332703#issuecomment-2467533117
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Note to myself (and anyone else). There isn't a bug here. The intended way to choose your gui type (e.g. gtk3) is:~~

    (ventoy.override { defaultGuiType = "gtk3"; })

~~if you do instead~~

    (ventoy.override { withGtk3 = true; })

~~then e.g. the correct `buildInputs` won't be loaded as they depend on the user boolean `defaultGuiType` not the internal boolean `withGtk3`. Hence it won't work. I must have been asleep when I opened this issue.~~

~~Closing due to user error (mine).~~
