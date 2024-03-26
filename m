From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcci-driver: patch to support linux 6.8
Date: Tue, 26 Mar 2024 23:31:24 +0000
Message-ID: <297430.c2021642923@nixpkgs.nixlore.dev>
In-Reply-To: <297430@nixpkgs.nixlore.dev>
References: <297430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297430#issuecomment-2021642923
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sweenu I just tested with 6.8 as well and got the same result. It "works" but it doesn't detect devices on its own, so you have to do the `new_device` hack. I wonder if the reason @Krutonium and @hughobrien seem to think it works might be because they're using the udev rule that does this `new_device` hack automatically? That was getting copy/pasted around on the NixOS Discourse and the ddcci-driver gitlab a lot.

But relying on users to have that workaround is not a *functioning* version of this driver. The only reason that udev rule was common is because of an as-of-yet-unresolved bug that doesn't affect everyone. This patch leaves it fundamentally broken for everyone, as far as I can tell. This needs to be fixed upstream. So in the meantime, yes, I think it's best to mark it broken on 6.8, and make sure it's obvious how to apply this patch in this PR so that anyone who still wants to can use the `new_device` hack.
