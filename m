From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Tue, 09 Jul 2024 04:47:16 +0000
Message-ID: <292324.c2216505893@nixpkgs.nixlore.dev>
In-Reply-To: <292324@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#issuecomment-2216505893
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed:
```shell
$ nix-build -A gitea.data-compressed
<...>
/nix/store/hpyrqp7wgip0gl0qypg992r6rma65vpx-gitea-1.22.1-compressed
$ ls -lh /nix/store/hpyrqp7wgip0gl0qypg992r6rma65vpx-gitea-1.22.1-compressed/
total 0
dr-xr-xr-x 1 root root  66 Jan  1  1970 options
dr-xr-xr-x 1 root root  34 Jan  1  1970 public
dr-xr-xr-x 1 root root 252 Jan  1  1970 templates
$ ls -lh /nix/store/hpyrqp7wgip0gl0qypg992r6rma65vpx-gitea-1.22.1-compressed/public/assets/
total 120K
dr-xr-xr-x 1 root root 2.4K Jan  1  1970 css
dr-xr-xr-x 1 root root 1.5K Jan  1  1970 fonts
dr-xr-xr-x 1 root root  694 Jan  1  1970 img
dr-xr-xr-x 1 root root  33K Jan  1  1970 js
lrwxrwxrwx 1 root root   90 Jan  1  1970 licenses.txt -> /nix/store/4hmsyay7qqnzzi6fm2fbzapd36w2p18l-gitea-1.22.1-data/./public/assets/licenses.txt
-r--r--r-- 1 root root  30K Jan  1  1970 licenses.txt.br
-r--r--r-- 1 root root  82K Jan  1  1970 licenses.txt.gz
