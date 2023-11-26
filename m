From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.3.43 -> 6.3.44
Date: Sun, 26 Nov 2023 11:29:13 +0000
Message-ID: <269842.rc1405380881@nixpkgs.nixlore.dev>
In-Reply-To: <269842.rc1405199701@nixpkgs.nixlore.dev>
References: <269842@nixpkgs.nixlore.dev> <269842.rc1405199701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269842#discussion_r1405380881
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
> @@ -15,17 +15,22 @@ let
> [...]
> -  buildInputs = [ (python3.withPackages (ps: [ ps.requests ])) ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    (python3.withPackages (ps: [ ps.requests ]))
> +  ];

> Isn't that just about "sha256" -> "hash"? The line gets changed anyway in a version bump, so I think that's OK.

Technically are changing `sha256` to `hash` and the SRI hash itself two changes. But that's usually combined like adding `refs/tags/` to avoid branch/tag issue when updating. The update bot is doing this anyways.

I think that it's a good trade-off to include formatting changes, high level changes and alike in updates as this will keep the amount of commits low and the maintenance work-flow straight forward and time-efficient. Of course, one could always squash the commit before merging (as we don't let GitHub do this) but would add additional tasks on the reviewer's plate.

IMHO, in regard of back-porting the argument of keeping the commits atomic weighted much more that changes which go to `master` only.

For sure, the line is a bit blurry what changes or amount of changes should go in one commit. Thus, it's good that a reviewer can always ask to split as the committer's opinion and the reviewers can differ.

> Is it an automated tool that did it?

Was done manually as `nixpkgs-fmt` will not go that far.

> Or did the author do it manually because they think it improves readability?

Readability? Perhaps, as always, that depends on the point of view. It was done to follow our code conventions a little closer and also to have easier to read diffs in the future. Short lists or attribute sets can be written on one line but this can't be alphabetically sorted by default tools.
