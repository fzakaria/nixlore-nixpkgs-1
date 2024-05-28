From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Tue, 28 May 2024 19:44:56 +0000
Message-ID: <315411.rc1617812258@nixpkgs.nixlore.dev>
In-Reply-To: <315411.patch.aad87c2aa8d0@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.patch.aad87c2aa8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1617812258
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -158,6 +158,24 @@ rec {
> [...]
> +      trim "   hello   "
> +      => "hello"
> +  */
> +  trim = s:
> +    let
> +      res = match "[[:space:]]*(.*[^[:space:]])[[:space:]]*" s;
> +    in
> +      optionalString (res != null) (head res);

Can you explain how this works and why it's correct? :sweat_smile: Ideally as a code comment :)
