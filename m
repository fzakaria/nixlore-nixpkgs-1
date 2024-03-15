From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.19.1 -> 4.22.1
Date: Fri, 15 Mar 2024 20:51:33 +0000
Message-ID: <296105.c2000424029@nixpkgs.nixlore.dev>
In-Reply-To: <296105@nixpkgs.nixlore.dev>
References: <296105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296105#issuecomment-2000424029
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think maybe the problem is that we successfully install the dependencies, then we `yarn install` again after everything is built to install just production dependencies.  But this second install does not have all the same setup that the first install does (looks like we add a `.yarnrc`, we skip the post install, do some patching, then we recurse and manually run all the scripts to replicate the post install).  I will do some more poking and see if I can get it working.
