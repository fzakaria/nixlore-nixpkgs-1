From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Mon, 20 Jan 2025 09:48:17 +0000
Message-ID: <368739.c2601919067@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2601919067
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Theoretically, for Nixpkgs/NixOS-side bugs and large omissions in Nixpkgs/NixOS-specific documentation, it's a GitHub issue, for «how to do things» which are complicated or not but probably not a Nixpkgs-side bug, thats Discourse (probably category «Learn»)
 
Ahhh I see!
Now i understand.
Will use discourse from now on whenever i have a doubt then.

> I have never looked into BtrFS space allocation. The fact that it is copy-on-write, and even removing a file sometimes need to allocate extra before freeing the space, doesn't help. The allocator behaviour probably depends a lot on the exact write/removal patterns.

Oh i never knew that even for deletion of a file, btrfs does somewhat of Cow here, but isn't there any rm -rf where btrfs doesn't need space and instead force deletes whatever we require?
This could possible fix the issues i am facing rn.

> Ext4 allocation is more straightforward in that sense, but you need to pre-spend the space on the maximum number of inodes you will ever have.

I see, but the extra space will still be utilized some way still, and i somewhat like the btrfs safety mechanisms
