From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 10:51:19 +0000
Message-ID: <299618.c2028010761@nixpkgs.nixlore.dev>
In-Reply-To: <299618@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#issuecomment-2028010761
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you forgot to update serve-d to the new lock format.

> do we put the dependencies in non-top level list/set in the lockfile? (dependencies in this case) 

> should the lockfile be {pname: { version, sha256 }, ...} or [ { pname, version, sha256 } ... ]

the nim lock file looks quite alike to your current approach

> or do we require user to manually call lib.importJSON 

I don't see a use case for handling the json value in nix and not directly from the generated file. If you really want to be versatile, you can do like callpackage which accepts a function or a file evaluating to a function. A bit like this:
`let actualData = if builtins.isPath arg then lib.importJSON arg else arg; `

> should the file even be JSON? 

this way you don't need to worry about escaping (what if there is a ${ in a string?). Also such metadata is better off as a pure data format than as a code format. "Old-style" (setup.py) python packaging format being python code has led to inordinate amount of pain and abuse. The ecosystem is moving to a pure data format (toml).
