From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: rule for Dygma Defy serial dev
Date: Thu, 21 Nov 2024 11:59:19 +0000
Message-ID: <349215.c2490942119@nixpkgs.nixlore.dev>
In-Reply-To: <349215@nixpkgs.nixlore.dev>
References: <349215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349215#issuecomment-2490942119
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blackxored I tried that and **it works**, which is cool, so no need to add myself to `dialout`. Without it it does not work. So I guess these changes are good to go!

```shell
getfacl: Removing leading '/' from absolute path names
# file: dev/ttyACM0
# owner: root
# group: dialout
user::rw-
user:nixos:rw-
group::rw-
mask::rw-
other::---
```

It would maybe be good to add something to the description for the user of this package, what needs to be done?
For example adding it to `services.udev.packages` etc.
