From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: fix build on darwin
Date: Mon, 12 Feb 2024 16:58:49 +0000
Message-ID: <288082.c1939148069@nixpkgs.nixlore.dev>
In-Reply-To: <288082@nixpkgs.nixlore.dev>
References: <288082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288082#issuecomment-1939148069
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering MacOS isn't really XDG complaint, I believe it is not a good idea to add it in supported platforms even though the derivation builds.

I won't swear it's the RightThing™️, but I confirmed the primary utility does sane things on macOS:
```console
$ result/bin/xdg-user-dir PUBLICSHARE
/Users/abathur/Public

$ result/bin/xdg-user-dir DOWNLOAD
/Users/abathur/Downloads

$ result/bin/xdg-user-dir DESKTOP
/Users/abathur/Desktop

$ result/bin/xdg-user-dir VIDEOS
/Users/abathur/Videos

$ result/bin/xdg-user-dir MUSIC
/Users/abathur/Music

$ result/bin/xdg-user-dir PICTURES
/Users/abathur/Pictures

$ result/bin/xdg-user-dir NOPE
/Users/abathur
``` 

Compare to NixOS:
```console
$ xdg-user-dir DOWNLOAD
/home/abathur/Downloads

$ xdg-user-dir NOPE
/home/abathur
```
