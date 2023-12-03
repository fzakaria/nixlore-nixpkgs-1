From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: 0.7.1 -> 0.8.0
Date: Sun, 03 Dec 2023 00:43:03 +0000
Message-ID: <265937.rc1412901179@nixpkgs.nixlore.dev>
In-Reply-To: <265937.rc1412871269@nixpkgs.nixlore.dev>
References: <265937@nixpkgs.nixlore.dev> <265937.rc1412871269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265937#discussion_r1412901179
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
> @@ -16,29 +16,28 @@ rustPlatform.buildRustPackage {
> [...]
> -    # Let only nix strip the binary by disabling cargo's `strip = true`, like buildRustPackage does.
> +    # Let only nix strip the binary by disabling cargo's `strip = true`, like
> +    # buildRustPackage does when not using just's setup hooks.
>      sed -i '/strip[[:space:]]*=[[:space:]]*true/s/true/false/' ./Cargo.toml
>    '';
>  
>    preBuild = ''
> +    # Used instead of justFlags because of spaces on MANIFEST_OPTS.

> Structure args do not need to get rid of Bash, you can manipulate it with e.g.: jq.

I was talking about getting rid of Bash as a programming language instead of mere glue.

>  But I disgress, back to the topic.

Yes.

>  So, Should the comment be kept or removed?

I vote for removing it, since it was not there already **and** it is backed up by the current status quo.

Since we and Okada disagree, you have the Minerva vote.
