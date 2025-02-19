From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dia no longer supports creating and opening gzipped .dia files
Date: Wed, 19 Feb 2025 17:00:27 +0000
Message-ID: <373513.c2669234675@nixpkgs.nixlore.dev>
In-Reply-To: <373513@nixpkgs.nixlore.dev>
References: <373513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373513#issuecomment-2669234675
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realize that the title does not match the steps to reproduce. Attached is a file that has worked perfectly to open until now, but where I only get a message box with "Error loading diagram ", and the following output on stdout: `.../block_diagram.dia:1: parser error : Start tag expected, '<' not found`
>
> Rename the file to block_diagram.dia, github does not allow the upload of a .dia file, but wanted the extension. Do not unpack the file, dia is supposed to do that itself! [block_diagram.dia.gz](https://github.com/user-attachments/files/18402554/block_diagram.dia.gz)

Thanks for reporting this! Experiencing the same thing with `dia` on `nixos-24.11`.

The good news is that this latest `dia` can open an older compressed diagram file if you decompress it first.

I am unfamiliar with how this package is built, but I am happy to explore some previous closures. The top line is my current version.
```
|                           dia drv                            |                       dia closure                        | link count | open gzip? |
|--------------------------------------------------------------|----------------------------------------------------------|------------|------------|
| 0qfwqbzd9250i96acsxbmbcz0qs2rqvp-dia-unstable-2023-09-28.drv | zkkln9dgx02bp5wmlq4y2v3k2d8b9qpl-dia-unstable-2023-09-28 |          3 | no         |
| 27qxaqr1fm6zs9day164sk6f2kbp5c16-dia-0.97.3.20170622.drv     | br00kr9z28hx7jyi4zcavhz3zrjvc9mk-dia-0.97.3.20170622     |         60 | yes        |
| cy16fr1ypa7v5jj95drvlm2jxqb67wpm-dia-unstable-2023-09-28.drv | z3dcsxh2l3kgm3z3i2y785hxgwpykdcf-dia-unstable-2023-09-28 |          3 | yes        |
| yw3q4rf8k0dhw60g58psj15xz7rg3mkw-dia-unstable-2022-12-14.drv | 43f5i9g3pjijkfkpwalffj75d2k31a11-dia-unstable-2022-12-14 |         61 | yes        |
```
