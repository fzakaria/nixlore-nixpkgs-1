From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 14 Jun 2024 18:32:43 +0000
Message-ID: <311811.rc1640207837@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632407086@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632407086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1640207837
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -56,58 +56,160 @@ let
> [...]
> -    ${lore.callback lore drv overrides}
> +    ${lore.callback lore drv}
> +    '' +
> +    # append lore from package's $out and drv.binlore (last entry wins)
> +    ''
> +    for lore_type in ${builtins.toString lore.types}; do
> +      if [[ -f "${drv}/nix-support/$lore_type" ]]; then
> +        cat "${drv}/nix-support/$lore_type" >> "$out/$lore_type"

I've waffled a little about where to put this. 

Open to changing it (whether here or later) so I'll just think out loud for now: 
- I think if we moved it into a `lib/` dir it'd be at risk of getting split off into a lib output when it's present (so I guess this is at least somewhat related to your other question about multiple outputs)?
- When I was first thinking about doing this I didn't feel like it was my place to take up part of the nix-support namespace and imagined this actually belongs in some new namespace that doesn't imply it's just for nix/nixpkgs internal purposes. I opened an issue in the architecture repo last year but it didn't go anywhere and has been since transferred into this repo (#295029).
- In #314937 I'm also tweaking the wrapper generators to output this data, and `nix-support/` does feel _more_ semantically appropriate from that perspective. Since this path is ~anticipating the other change, maybe it feels less out-of-place with that in frame?
