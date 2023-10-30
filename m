From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/installation-usb: add more flags to dd
Date: Mon, 30 Oct 2023 10:10:54 +0000
Message-ID: <263794.c1784868366@nixpkgs.nixlore.dev>
In-Reply-To: <263794@nixpkgs.nixlore.dev>
References: <263794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263794#issuecomment-1784868366
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What effect does `conv=fsync` have with `oflag=direct`? Wouldn't the latter already be sufficient?

It would also update inode metadata (which I don't think is given by O_DIRECT).
Probably that is not important for block devices, more if you would dd to a file. I don't have a strong opinion if we should have both or just one of them but it shouldn't be an expensive operation.
