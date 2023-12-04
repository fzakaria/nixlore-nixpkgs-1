From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/sshx, nixosTests.sshx}: init
Date: Mon, 04 Dec 2023 18:05:45 +0000
Message-ID: <271948.c1839192549@nixpkgs.nixlore.dev>
In-Reply-To: <271948@nixpkgs.nixlore.dev>
References: <271948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271948#issuecomment-1839192549
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also it would be nice to let nginx serve the assets directly, so they come with ETag header and so on.

That's not how it's supposed to work though. `sshx-server` expects there to `./build` directory with the assets, and it uses `tower_http` to serve it. All I am doing is patching the path to be the outPath of the assets we built with Nix rather than just some relative path. I don't think we should re-engineer how the serving of the web UI should work, that's up for upstream to decide.
