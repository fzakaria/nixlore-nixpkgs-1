From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Mon, 16 Dec 2024 18:32:29 +0000
Message-ID: <359126.c2546355486@nixpkgs.nixlore.dev>
In-Reply-To: <359126@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#issuecomment-2546355486
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can simply default to not building the UI, and maybe expose an alias like `bindiff-with-ui` if users want to opt into that

The problem seems to be that we can't build the UI from source, because yFiles is not available.

Thus we can only ever have UI if we use the binary release.

Does it make sense to package both the binary release and the build from sources at the same time - or should we then stick to the binary?

> it will error out when the --ui flag is passed since it can't find the UI jar, but other than that it works just fine.

Or... would it be possible to build everything from source and then only load the UI.jar from the binary releases?
