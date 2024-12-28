From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd.systemd FIDO2 support broken
Date: Sat, 28 Dec 2024 17:04:00 +0000
Message-ID: <368856.c2564381383@nixpkgs.nixlore.dev>
In-Reply-To: <368856@nixpkgs.nixlore.dev>
References: <368856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368856#issuecomment-2564381383
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, looks like that works because `systemd-cryptsetup` will just [wait for a `security-device`](https://github.com/systemd/systemd/blob/80797bbb919b3ccde4e51b349f3ca70c1157053e/src/cryptsetup/cryptsetup.c#L1542-L1544) automatically via udev. So of course the udev parts to implement that are necessary. Fix looks good to me. PR welcome :)
