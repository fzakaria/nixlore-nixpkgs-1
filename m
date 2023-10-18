From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Wed, 18 Oct 2023 16:26:39 +0000
Message-ID: <261857.c1768907815@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1768907815
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> If I understand it correctly, the 'manual' update process would now be to build this derivation and copy everything to the boot/firmware partition?

Exactly. We can try adding a (semi-)automated update mechanism that would do that for us - i.e. something like 
```sh
mkdir -p /boot/firmware
mount /boot/firmware
... copy (if newer / diffferent hashes or so) ...
umount /boot/firmware
```
