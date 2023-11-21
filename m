From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: init ansi module
Date: Tue, 21 Nov 2023 12:51:53 +0000
Message-ID: <267189.rc1400556065@nixpkgs.nixlore.dev>
In-Reply-To: <267189.patch.d7304f5d866e@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev> <267189.patch.d7304f5d866e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189#discussion_r1400556065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ansi.nix b/lib/ansi.nix
> @@ -0,0 +1,59 @@
> [...]
> +    # Text to encapsulate by style.
> +    text:
> +    let
> +      ansiBefore = builtins.concatStringsSep "" styles;
> +    in
> +    if text == ""
> +    then ""
> +    else "${ansiBefore}${text}${reset}";

I am not sure if the intended behavior to just concat the empty string would be what we want here
