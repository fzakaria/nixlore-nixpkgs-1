From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-container: add /run to squashfs
Date: Mon, 30 Oct 2023 14:09:29 +0000
Message-ID: <264276.c1785297493@nixpkgs.nixlore.dev>
In-Reply-To: <264276@nixpkgs.nixlore.dev>
References: <264276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264276#issuecomment-1785297493
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my own image server I used the unstable squashfs image https://images.mkg20001.io/

No extra flags, security.nesting and security.privileged are both false

Have you tested since systemd-run was introduced for the? There were other issues like "ln" being missing d156ab6c9c98a . Maybe this is new since that was introduced.

You can test it yourself

````
lxc remote add mkg https://images.mkg20001.io --protocol=simplestreams
lxc launch mkg:nixos/unstable/amd64/default
````

LXD version is 5.18
