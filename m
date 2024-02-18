From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.buildImageWithNixDb` does not produce reproducible images
Date: Sun, 18 Feb 2024 19:47:02 +0000
Message-ID: <289813.c1951427073@nixpkgs.nixlore.dev>
In-Reply-To: <289813@nixpkgs.nixlore.dev>
References: <289813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289813#issuecomment-1951427073
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix itself does not pass registration times to the `closure-info` derivation, so that part of Nix is in the clear.
It's the Nix provided by Nixpkgs that runs inside the sandbox that's at fault here.

(`nix-repl> :b runCommand "outs" { __structuredAttrs = true; exportReferencesGraph = {"closure" = ["/nix/store/63l345l7dgcfz789w1y93j1540czafqh-hello-2.12.1" ]; }; rootPaths = [ hello ]; } ''cp $NIX_ATTRS_JSON_FILE $out''`)

> I don't know if the proper fix is to adjust `nix` to allow reading from `SOURCE_DATE_EPOCH` or something similar in this case, or to change `dockerTools.buildImageWithNixDb` to reset the timestamps instead.

This seems like a good idea, as long as this behavior is not applied to untrusted users (in a daemon setup), but untrusted users probably can't run an import anyway. Need to make sure though.

The workaround with the sqlite command can be added to dockerTools, as it will be relevant for quite some time. Could you open a PR?
