From: "plougher" <plougher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: Iso images (because of squashfs)
Date: Tue, 18 Mar 2025 06:01:51 +0000
Message-ID: <390696.c2731767983@nixpkgs.nixlore.dev>
In-Reply-To: <390696@nixpkgs.nixlore.dev>
References: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696#issuecomment-2731767983
X-GitHub-Login: plougher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the author and maintainer of Squashfs, and so I obviously have an interest here.

At the moment it is unclear whether it is an issue with nixpkgs, nix or squashfs.  If after debugging you decide it is Squashfs then you can raise an issue on the Squashfs-tools repository (https://github.com/plougher/squashfs-tools).

I had a couple of observations on the above comments.

> If you build the code snippet given above on a NixOS, you'll always find the same result so it seems reproducible.
However, if you do the same on a non-NixOS machine (Xubuntu or Ubuntu are given as examples in the repo) then, on some machines it gives a different result.  Luckily, it seems to always fail in a vm with the method described in the repo.

Is Mksquashfs being used to generate the Squashfs filesystem?   If so, then I would not expect Mksquashfs to perform differently on NixOS and a non-NixOS machine given the same input.    In other words, what is the difference between the two environments?

> It also seems that the changes are minimal (the number of bytes handled by the squashfs file and some data at the end).

I would like further clarification as to what is being described here.  In particular ```the number of bytes handled by the squashfs file``` .  Does this refer to the number of bytes input to Mksquashfs, or the number of bytes output by Mksquashfs?  Obviously if the input to Mksquashfs differs then it won't generate the same filesystem.  Also what does ```some data at the end``` mean?  Zeroes at the end of the Squashfs file?  Random junk at the end of the Squashfs, or something else?

> In order to reduce the scope of the research, we focused on squashfs. We found that a small squashfs file with a specific version of nixpkgs#aws-c-common yields the issue. The package itself seems to not be the issue since we were able to reproduce the issue with other packages. We wanted to keep only one package and it ended up being this one.

Do you mean building a Squashfs file that contains only one package (and nothing else) , and that package is a specific version  of nixpkgs#aws-c-common produces a non-reproducible Squashfs file?  On both NixOS and Xubuntu/Ubuntu or only Xubuntu/Ubuntu?

>  If the nixpkgs from the repo is updated, then the issue doesn't appear anymore in the small example of the repo but still appears in the iso building case.

Why would updating nixpkgs alter the situation?  Different versions of Mksquashfs, libraries and/or something else?

At the moment it is impossible to establish from the above, whether the Squashfs file differences are due to different input to Mksquashfs, the command line to Mksquashfs is different, or because Mksquashfs is generating different output with exactly the same input and command line arguments.

If Mksquashfs **is** generating different output with exactly the same input and command line arguments **but only on Xubuntu/Ubuntu** then it may be a problem with their version of Mksquashfs, their build of Mksquashfs, or their version of the libraries Mksquashfs uses, rather than a bug in upstream Mksquashfs per-se.  Which is why it is always important to know what the differences are.

I'll be interested in knowing the answers to the above.
