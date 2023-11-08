From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 08 Nov 2023 19:20:40 +0000
Message-ID: <264621.c1802506706@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1802506706
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using `rev` mode, you need to compare your branch's head to its merge base with master (assuming it's based on master); in other words the commit your branch is "based on".

You seem to have based your branch on staging however, so you're going to need to build quite a lot of packages either way.

I usually base my branches on master/unstable for this reason. With staging you obviously need to be careful and check whether that master has made its way into the target branch yet (because [sometimes it might not have](https://github.com/NixOS/nixpkgs/pull/204198#issuecomment-1398948785)) but it makes working on the branch and reviewing _much_ easier.  
If there are merge conflicts, you'd obviously have to rebase onto staging but that rarely happens IME.
