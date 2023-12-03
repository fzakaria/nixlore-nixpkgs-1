From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Sun, 03 Dec 2023 02:05:41 +0000
Message-ID: <271731.c1837309841@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-1837309841
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am aware that `by-label` is a property of GPT whereas `by-partlabel` lives in the filesystem.
The NixOS manual itself suggests "root-partition" as an example "label".

Let's just take Gparted as the lead here, I trust they have thought this through much more deeply than either of us :)

`by-label` is what corresponds to `Name` in Gparted, and `by-partlabel` corresponds to `Label` in Gparted.
NixOS is flouting this convention which leads to users making assumptions and getting into trouble.

Note that `fileSystems.<name>.encrypted.label` also use the `label` terminology.

Perhaps `fileSystems.label` should be renamed `fileSystems.gptlabel` and `partlabel` should become `fileSystems.fslabel` to prevent any future confusion.
