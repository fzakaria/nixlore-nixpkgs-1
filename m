From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `replicate`
Date: Tue, 31 Oct 2023 18:20:52 +0000
Message-ID: <261676.rc1378009124@nixpkgs.nixlore.dev>
In-Reply-To: <261676.patch.206d20426cb2@nixpkgs.nixlore.dev>
References: <261676@nixpkgs.nixlore.dev> <261676.patch.206d20426cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261676#discussion_r1378009124
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -144,6 +144,19 @@ rec {
> [...]
> +
> +    Example:
> +      replicateString 3 "v"
> +      => "vvv"
> +      replicateString 5 "hello"
> +      => "hellohellohellohellohello"
> +  */
> +  replicateString = n: s: concatStrings (lib.replicate n s);

Hmm how about just calling this `replicate` and not exposing it under `lib.*`? Then users can still use `lib.strings.replicate` instead of `lib.replicateString`.
