From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `replicate`
Date: Tue, 31 Oct 2023 18:22:31 +0000
Message-ID: <261676.rc1378010615@nixpkgs.nixlore.dev>
In-Reply-To: <261676.rc1378009124@nixpkgs.nixlore.dev>
References: <261676@nixpkgs.nixlore.dev> <261676.rc1378009124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261676#discussion_r1378010615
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

Generally `lib` is moving towards not exposing all functions in the top level.
