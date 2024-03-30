From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 11:03:24 +0000
Message-ID: <299618.c2028013825@nixpkgs.nixlore.dev>
In-Reply-To: <299618@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#issuecomment-2028013825
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > or do we require user to manually call lib.importJSON
> 
> I don't see a use case for handling the json value in nix and not directly from the generated file. If you really want to be versatile, you can do like callpackage which accepts a function or a file evaluating to a function. A bit like this: `let actualData = if builtins.isPath arg then lib.importJSON arg else arg; `

I like this idea, this way I can remove `extraDubDeps`.



> you forgot to update serve-d to the new lock format.

It looks like I accidentally committed it once (I didn't mean to).
