From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Fri, 04 Oct 2024 17:31:14 +0000
Message-ID: <334243.c2394208512@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2394208512
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bmanuel after further investigation and talking with @reckenrode the x86_64 build cannot be achieved unfortunately at the moment (Darwin SDKs + rust issues).

Supporting kext is not worth it.

Also the sw_vers inside DarwinTools should have an incorrect version and would build the kext instead of the dext (can pls you double check this? An output from sw_vers should be enough)
I would have a patch for removing the sw_vers dependency that would make this work on arm
Also because the 1.80 time package issues is not buildable manually

I have a full patch but cannot test it as I'm not on arm, I can create a PR 

On x86_64 atm I'm using the binary
