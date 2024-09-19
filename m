From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Thu, 19 Sep 2024 10:16:05 +0000
Message-ID: <341421.c2360585037@nixpkgs.nixlore.dev>
In-Reply-To: <341421@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#issuecomment-2360585037
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not happy with the current implementation, yet. Two reasons:
- cycle detection to prevent infinite loops of calling pg_config.sh itself is potentially brittle when someone creates a wrapper script around it. This can be improved by setting an environment variable before calling the pg_config in PATH and checking that instead.
- when I execute this script on my local system, I get entirely different values returned - because I do **have** a pg_config on path. This means the script will return potentially entirely wrong stuff. We can improve that, by calling `pg_config --bindir` first - and confirming that the pg_config we are about to call will actually "belong" to the same derivation that we're currently in.
