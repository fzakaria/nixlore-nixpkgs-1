From: "mario-holubar" <mario-holubar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Color channels swapped in OpenGL applications after upgrade to NixOS 24.11
Date: Tue, 31 Dec 2024 00:05:36 +0000
Message-ID: <368424.c2566022002@nixpkgs.nixlore.dev>
In-Reply-To: <368424@nixpkgs.nixlore.dev>
References: <368424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368424#issuecomment-2566022002
X-GitHub-Login: mario-holubar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my, you're right. I didn't even realize hahah

Did some more digging and found [this](https://discourse.nixos.org/t/nixos-of-intel-core-ultra/46970) and [this](https://discourse.nixos.org/t/proper-configuration-for-intel-meteor-lake-core-ultra-7-155h/52154) thread.
Added this to my config:
```
boot.kernelPackages = pkgs.linuxPackages_latest;
boot.initrd.kernelModules = ["xe"];
```
And it resolved the issues.

Maybe this should be added to the wiki for other Meteor Lake users.
