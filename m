From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: can't mount multi-device FS by UUID
Date: Fri, 24 Nov 2023 18:03:56 +0000
Message-ID: <269401.c1825967361@nixpkgs.nixlore.dev>
In-Reply-To: <269401@nixpkgs.nixlore.dev>
References: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401#issuecomment-1825967361
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the actual issue seems to be that `mount.bcachefs UUID=088a3d70-b54c-4437-8e01-feda6bfb7236 /mnt` works (but prints a bunch of errors), `bcachefs mount UUID=088a3d70-b54c-4437-8e01-feda6bfb7236 /mnt` works, but `mount -t bcachefs UUID=088a3d70-b54c-4437-8e01-feda6bfb7236 /mnt` doesn't. I guess this is an util-linux issue then

It works perfectly fine in initrd, so I suppose there's no problem in practice
