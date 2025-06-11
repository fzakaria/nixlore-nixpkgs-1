From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Wed, 11 Jun 2025 12:49:50 +0000
Message-ID: <412768.rc2140048476@nixpkgs.nixlore.dev>
In-Reply-To: <412768.patch.98380fcfe11b@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev> <412768.patch.98380fcfe11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2140048476
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -35,7 +36,7 @@
>  
>  ### Breaking changes {#sec-nixpkgs-release-25.11-lib-breaking}
>  
> -- Create the first release note entry in this section!
> +- `versionCheckHook`: Packages that previously relied solely on `pname` to locate the program used to version check, but have a differing `meta.mainProgram` entry, might now fail.

This is an abundance of caution, which is admirable, but this change in behavior doesn't rise to the level of the breaking changes in the other releases. It's sort of the normal "[seasonal ground movement](https://www.bgs.ac.uk/geology-projects/shallow-geohazards/clay-shrink-swell/)" of the Nix environment. I also think there are, roughly speaking, no such derivations out there. So I would lean towards documenting this in the "other notable changes" as part of the `meta.mainProgram` paragraph, because that's the action we expect the user to take.
