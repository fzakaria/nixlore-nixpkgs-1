From: "ymstnt" <ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_beeper_3.110.1_=E2=86=92_4.0.623?=
Date: Thu, 03 Apr 2025 06:13:37 +0000
Message-ID: <389967.c2774596232@nixpkgs.nixlore.dev>
In-Reply-To: <389967@nixpkgs.nixlore.dev>
References: <389967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389967#issuecomment-2774596232
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another question - can you explain the `postExtract` script?
> 
> When you say `# disable creating a desktop file and icon in the home folder during runtime` do you mean that the appImage would actually try to create a desktop file every time?

Yes, I've found that upon running Beeper, the app itself puts stuff into the home folder, including a .desktop entry and its own icon. 

However, that is done poorly, has some attributes set wrong. Those still override the .desktop entry and icon created by nix, but because of those wrong attributes, your DE will ignore it, no launcher entry will show up.

I haven't checked if this behavior is still there.
