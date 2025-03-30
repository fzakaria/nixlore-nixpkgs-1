From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Come up with a more appropriate flag name for the confusing `--use-remote-sudo`
Date: Sun, 30 Mar 2025 15:08:40 +0000
Message-ID: <342657.c2764604056@nixpkgs.nixlore.dev>
In-Reply-To: <342657@nixpkgs.nixlore.dev>
References: <342657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342657#issuecomment-2764604056
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You know how annoying it is to have to explain things that you can easily figure out yourself?

It's not easy if you don't have any context or clues but a bunch of big files. But now I see that I could've grepped the flag name in the project directory.

> [nixpkgs/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py](https://github.com/NixOS/nixpkgs/blob/0ead593c55ef659b75a04fd8cbc92c38090d054c/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py#L163-L167)
>
> It also very helpfully gives an error if you forget to use the new remote-related flag correctly.
> 
> [nixpkgs/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py](https://github.com/NixOS/nixpkgs/blob/5cbdedb01ff4c92c12bf3b4cb9f3b359e1cac834/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py#L150-L153)

Wow, 3 flags for one thing, huh, one of which is deprecated. From the description of the 2 arguments, it looks like the `--sudo` will ask for the password when a sudo command is executed, but the `--ask-sudo-password` will ask for the password ahead of time, and it currently will fail (after waiting) if the password was incorrect. I mean, yeah, but it will ask for sudo password regardless (if it's not cached), so the names/descriptions could be better. I guess I can open an issue about that.

https://github.com/NixOS/nixpkgs/blob/53673a2933fb84da39b31f4a824a386e4b39a631/pkgs/by-name/ni/nixos-rebuild-ng/README.md?plain=1#L111-L124

I don't understand one thing here: do you actually have to pass `--target-host` in order to use `--ask-sudo-password`?
