From: "hexclover" <hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sat, 18 Nov 2023 07:24:07 +0000
Message-ID: <262506.c1817423155@nixpkgs.nixlore.dev>
In-Reply-To: <262506@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#issuecomment-1817423155
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long delay, but since 23.11 is close to release maybe we should get this done ASAP. So, to confirm, @Atemu, our first step is to change `appimageTools.wrapType2` to accept & forward `pname` + `version` instead of `name`, right? I tested it and it broke several packages. How should I organize the changes then? Should I open a new pull request containing the following commits:
- 1 commit that changes `wrapType2`
- 1 commit for *each* package whose build is broken by the first commit
