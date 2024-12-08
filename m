From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sun, 08 Dec 2024 21:15:46 +0000
Message-ID: <362481.c2526385618@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#issuecomment-2526385618
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danielbarter but what does this label do on a tmpfs? I don't think tmpfs supports labels, does it?

Yeah, I don't think it does anything. I think we should probably throw an exception if labels are set for tmpfs. I was inadvertently setting the label, so `9226d4e` broke my image booting. The fix was not setting the label. 

All I am trying to say is that `9226d4e` is potentially going to break some systems which boot of a tmpfs IF they had a label set. Labels shouldn't be set for tmpfs, but there was nothing stopping it from happening before, so it was easy to do by accident (under a few layers of abstraction, say).
