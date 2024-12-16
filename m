From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nuget-to-nix` fails only via `fetch-deps` on certain .NET project
Date: Mon, 16 Dec 2024 15:35:28 +0000
Message-ID: <363497.c2545951364@nixpkgs.nixlore.dev>
In-Reply-To: <363497@nixpkgs.nixlore.dev>
References: <363497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363497#issuecomment-2545951364
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is more about breaking users' expectations. If everyone else (including the SDK themselves) have the nuget.org repo by default, there's no reason for them to add it on their own config as it's redundant and we're the only ones that break that assurance.

The `nuget.config` file has an explicit mechanism for ignoring the globally configured repos which is the `<clear/>` line, without it, the expectation is that there'll at least be the nuget.org repo unless the users themselves do something to remove it from there.
