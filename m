From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Thu, 28 Aug 2025 23:27:49 +0000
Message-ID: <405920.rc2308778796@nixpkgs.nixlore.dev>
In-Reply-To: <405920.rc2308663480@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev> <405920.rc2308663480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#discussion_r2308778796
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchMazetteDeps/default.nix b/pkgs/build-support/fetchMazetteDeps/default.nix

For better or worse, this is an existing nixpkgs pattern: I based `fetchMazetteDeps` heavily on `fetchYarnDeps`. (Of course, there are also various \*2nix tools for other ecosystems, which I think are closer to your preferred approach.)

My suspicion is that, given upstream have written their own bespoke tool for downloading dependencies, they will make heavier use of it in the future, so writing snippets of bash by hand to finagle the correct files into the correct places will be an ongoing maintenance annoyance without assistance from either a `fetchMazetteDeps` or a `mazette2nix`. Given the complexity of configuration mazette supports, I don't much feel like writing a `mazette2nix` myself...

Noting an idea for later so I don't forget about it: could we use (generated?) nix derivations to populate the mazette cache, then invoke mazette to get the cached files into the right places?
