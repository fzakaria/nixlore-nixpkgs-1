From: "foxfriends" <foxfriends@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Mon, 30 Oct 2023 00:27:04 +0000
Message-ID: <261889.c1784300259@nixpkgs.nixlore.dev>
In-Reply-To: <261889@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#issuecomment-1784300259
X-GitHub-Login: foxfriends
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible these are bugs in syncat, let me know if i need to update it in any way. It's hardly a battle tested application at this point, especially not the language plugin/installation part.

A small workaround probably worth adding, since finding cc is going to be a problem for every platform anyone tries to run syncat on, would be to detect that the built in usage of cc will not work and print out some error that explains how to manually build the tree-sitter. That doesn't technically need to happen inside of syncat, it's just going to be dynamically linking to whatever grammar you have in the expected location. Worth noting that `npm` is also a dependency in the same way (used if the tree-sitter C files are not checked in to the language's repo). I'll try and add better failure handling around here soon

Admittedly the runtime cc dependency is a bit of a hack, but originally I had it with languages built into syncat at compile time. Problem was the resulting binary size was HUGE and crates.io was rejecting me publishing it like that, so I don't think switching back to that is really an option.
