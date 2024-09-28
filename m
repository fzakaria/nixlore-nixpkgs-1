From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nexusmods-app won't start .desktop file
Date: Sat, 28 Sep 2024 09:07:10 +0000
Message-ID: <318567.c2380575642@nixpkgs.nixlore.dev>
In-Reply-To: <318567@nixpkgs.nixlore.dev>
References: <318567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318567#issuecomment-2380575642
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do see that the .desktop file do set itself up under .local/share/applications/, but I am getting the impression that it only deals with the URL handler.

That is the intended purpose of that file, yes. However I think it can lead to issues when there's multiple desktop entries of the same name (in different locations).

Thankfully, the [newer versions](https://github.com/NixOS/nixpkgs/pull/331150) will not install a desktop entry at runtime. Instead the nix package will include a desktop entry that handles both launching and the URL mimetype.

However you'll still have to manually remove the old `~/.local/share/applications/com.nexusmods.app.desktop` as it will override the new version's desktop entry.
