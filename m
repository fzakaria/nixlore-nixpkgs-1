From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: rule for Dygma Defy serial dev
Date: Sun, 17 Nov 2024 20:56:55 +0000
Message-ID: <349215.c2481549606@nixpkgs.nixlore.dev>
In-Reply-To: <349215@nixpkgs.nixlore.dev>
References: <349215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349215#issuecomment-2481549606
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gives the current user rw permissions on `/dev/ttyACM0`. I'm no expert but without it, the file had no ACL and I couldn't open Bazecor or have it detect the device.
You could run `getfacl /dev/ttyACM0` and see what it looks like without this rule, with the rule mine looks like this:
```
# file: dev/ttyACM0
# owner: root
# group: dialout
user::rw-
user:xored:rw-
group::rw-
mask::rw-
other::---
```

and here's the file:
```crw-rw----@ 166,0 root dialout 15 Nov 09:31  /dev/ttyACM```
