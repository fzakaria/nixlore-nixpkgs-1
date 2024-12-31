From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owmods-gui: init at 0.15.0
Date: Tue, 31 Dec 2024 21:38:39 +0000
Message-ID: <369213.c2566721799@nixpkgs.nixlore.dev>
In-Reply-To: <369213@nixpkgs.nixlore.dev>
References: <369213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369213#issuecomment-2566721799
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh interesting, if it's patching the game to be modded that most likely means its just failing to invoke the Heroic games URI to launch it (`com.epicgames.launcher://apps/starfish%3A601d0668cef146bd8eef75d43c6bbb0b%3AStarfish?action=launch&silent=true`) this could be a few issues, some of them not being because of the manager.

Interesting. I took a look around. The flatpak version prompts me to set the appropriate mime type:

![Screenshot_20241231_153156](https://github.com/user-attachments/assets/67361f30-e014-4ae9-b2bb-a08d14c8045c)

I don't get that with the nix package.... at least not before. Now I get prompted for it after doing it once with the flatpak version. Odd.

Regardless, it still doesn't launch for me with either nix or flatpak, so I'll chalk this up to something I'm doing in my setup.

EDIT: I found an issue upstream that basically fixes the issue for me. https://github.com/ow-mods/ow-mod-man/issues/790 I did as this user did and created/selected an OW shortcut instead of Heroic. All issues resolved after that, so it seems like an upstream or Heroic issue.
