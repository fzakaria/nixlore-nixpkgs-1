From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sat, 07 Dec 2024 06:51:13 +0000
Message-ID: <362481.c2524974987@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#issuecomment-2524974987
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module currently infrecs for... obvious reasons, I haven't had the time to rework my solution last night.

You're right, we would rather use assertions here but that would require me to undo the changes from the previous PR because outside of the submodule, label and device are *always* set simultaneously while label is set manually. 

I wanted to assert *before* we set device, but since that needs to access `config.device` an infinite recursion occurs.
