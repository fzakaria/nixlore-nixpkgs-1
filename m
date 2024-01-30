From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Tue, 30 Jan 2024 20:36:03 +0000
Message-ID: <284874.rc1471919745@nixpkgs.nixlore.dev>
In-Reply-To: <284874.rc1471866439@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev> <284874.rc1471866439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#discussion_r1471919745
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -256,6 +256,28 @@ rec {
>      # String to return if condition is true
>      string: if cond then string else "";
>  
> +  /* Like `optionalString`, but returns `null` if `cond` is false.

@ElvishJerricco The intended meaning is the same as `optionalString` (use this value if this condition holds), it's purely a matter of different contexts having different no-ops (the empty string is the unit of string concatenation while null is the "unit" of derivation attribute assignment). Do you think `optionalString` is misnamed too?

@adamcstephens The reason is explained in the docstring: For derivations, adding an empty string attribute is not a no-op, it causes a rebuild. Adding a null is a no-op.
