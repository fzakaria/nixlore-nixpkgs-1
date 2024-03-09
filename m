From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Sat, 09 Mar 2024 15:33:53 +0000
Message-ID: <294516.c1986887357@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#issuecomment-1986887357
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just the fact that it's not always build.xml which contain xml build instructions can cause problems, if we miss a jar task in that file. This wouldn't be solved by xml tooling either. This also makes it more difficult to create a setup-hook for it. Also, there used to be a setup hook using `ant`, but calling `ant` is very easy, and using that hook probably just made it harder. 

Also, `--replace-fail` will fail if there is nothing to replace, so I'd say it's pretty robust
