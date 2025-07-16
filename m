From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jdk8
Date: Wed, 16 Jul 2025 09:28:59 +0000
Message-ID: <425323.c3077738933@nixpkgs.nixlore.dev>
In-Reply-To: <425323@nixpkgs.nixlore.dev>
References: <425323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425323#issuecomment-3077738933
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure if this is related, but the openjdk derivation uses `disallowedReferences` (https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fdevelopment%2Fcompilers%2Fopenjdk%2Fgeneric.nix#L654-L657), which has no effect when `__structuredAttrs` is set to `true` (https://nix.dev/manual/nix/2.24/language/advanced-attributes.html#adv-attr-structuredAttrs).
> 
> ftr, this still works in nixpkgs, because of #357054. We map those `disallowedRefernces` to `outputChecks` automatically.

Yeah, I ended up finding that out later.
I've been trying to figure out what's happening and I have no clue lmao.

It happens when __structuredAttrs = true; and separateDebugInfo = false; so not related to the changes in separateDebugInfo. Now I'm trying to diff the build logs with set -x to see if there are any differences in the commands that are executed, because at least the java binary in the jre output seems to be different with __structuredAttrs = true...
