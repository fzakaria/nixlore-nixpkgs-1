From: "npulidomateo" <npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typora: fix
Date: Thu, 05 Dec 2024 21:46:41 +0000
Message-ID: <362036.c2521521068@nixpkgs.nixlore.dev>
In-Reply-To: <362036@nixpkgs.nixlore.dev>
References: <362036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362036#issuecomment-2521521068
X-GitHub-Login: npulidomateo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark Thanks a lot for looking into this.

The spellcheck issue seems to be a permissions problem. Typora creates the folder `~/.config/Typora/typora-dictionaries` and then tries to download the dictionaries there. 

In my system that folder is created without write permissions (only read and execute permissions for everybody). If you give it write permissions then Typora installs the dictionaries with no problem.
