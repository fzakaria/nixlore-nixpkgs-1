From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addNugetDeps.fetch-deps: remove `set -u`
Date: Thu, 19 Dec 2024 15:27:12 +0000
Message-ID: <366556.c2554616864@nixpkgs.nixlore.dev>
In-Reply-To: <366556@nixpkgs.nixlore.dev>
References: <366556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366556#issuecomment-2554616864
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also turn things on and off, but I think it's important to call `genericBuild` with something as close as possible to the way the builder is normally run.

I'm not 100% sure where that comes from, but for example a derivation might have `"/nix/
store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash",["-e","/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default
-builder.sh"]`.

Also, we should probably pull this into the nuget-to-json backport before merging it.
