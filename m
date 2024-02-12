From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: fix darwin builds
Date: Mon, 12 Feb 2024 17:00:24 +0000
Message-ID: <288313.c1939150840@nixpkgs.nixlore.dev>
In-Reply-To: <288313@nixpkgs.nixlore.dev>
References: <288313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288313#issuecomment-1939150840
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noted this elsewhere, but for posterity here's a comparison of output from the primary command on macOS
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

and NixOS:
```console
$ xdg-user-dir DOWNLOAD
/home/abathur/Downloads

$ xdg-user-dir NOPE
/home/abathur
```
