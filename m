From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Minor LLVM improvements
Date: Thu, 08 Aug 2024 21:19:54 +0000
Message-ID: <333146.c2276669174@nixpkgs.nixlore.dev>
In-Reply-To: <333146@nixpkgs.nixlore.dev>
References: <333146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333146#issuecomment-2276669174
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure many packages still rely on LLVM versions 12 - 15 in Nixpkgs. I think it would be better if we were to make that change once more packages move away to newer versions. Will bring this up with the rest of the LLVM maintainers though.

All of those will still build, since if Nix builds something it'll obviously build all of its dependencies. They're building today, right? But what this influences are the packages like lldb where no other package takes a dependency on them. After this PR, Hydra will now build them where it previously didn't. And they'll show up in search results where they previously didn't.
