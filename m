From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: init toSentenceCase
Date: Wed, 19 Feb 2025 10:38:32 +0000
Message-ID: <381802.rc1961413313@nixpkgs.nixlore.dev>
In-Reply-To: <381802.patch.b109863c255f@nixpkgs.nixlore.dev>
References: <381802@nixpkgs.nixlore.dev> <381802.patch.b109863c255f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381802#discussion_r1961413313
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1424,6 +1424,38 @@ rec {
> [...]
> +    :::
> +  */
> +  toSentenceCase = str:
> +    let
> +      firstChar = substring 0 1 str;
> +      rest = substring 1 (stringLength str) str;
> +    in
> +    toUpper firstChar + toLower rest;

I might be wrong but i think substring doesn't propagate the string context. So if not we should propagate it manually. 
```suggestion
    addContextFrom str (toUpper firstChar + toLower rest);
```
