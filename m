From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Mon, 04 Dec 2023 15:13:40 +0000
Message-ID: <271731.c1838854655@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-1838854655
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are indeed right and I am wrong.

Let me come on a bit less stubborn and instead state what I think are the problems. I am curious what solutions both you would propose.

To me it seems there are these problems:
1. `.label` is too ambiguous to someone glancing over it
For me it was lucky because it was just my swap partition, but I imagine someone in the future will also assume `.label` refers to `by-partlabel` (which I feel is not a gigantic leap to make), footgun themselves and lose access to their root partition. Then they'll either need to be comfortable in SystemD's emergency shell, or have a LiveUSB at the ready.

2. `.partlabel` doesn't exist yet
Like mentioned by @eclairevoyant, this needs to be written. I might check out how `.label` works and take it from there

3. `encrypted.label` also uses `.label`
This is much less of an issue / priority as here the label refers to `/dev/mapper/<label>` and as I understand (wrongly?) that's the only way to really use a label with an encrypted device, but I feel it should be included for posterity as we're already talking about `.label` being aspecific

Perhaps for 1. a verification could be done if whatever is entered in `.label` exists in `/dev/disk/by-label/mypartition` (technically "volume" if I understand it right). Maybe even suggest the use of either (a future) `.partlabel` or  `device = /dev/disk/by-partlabel/mypartition` if it doesn't exist in `by-label` but does in `by-partlabel`.
But that's just me brainstorming, and I'd rather hear your solutions before I say something stupid again : )
