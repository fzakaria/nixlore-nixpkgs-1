From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: quote string config values
Date: Sun, 12 May 2024 20:19:51 +0000
Message-ID: <310616.rc1597707712@nixpkgs.nixlore.dev>
In-Reply-To: <310616.rc1597578124@nixpkgs.nixlore.dev>
References: <310616@nixpkgs.nixlore.dev> <310616.rc1597578124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310616#discussion_r1597707712
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -10,6 +10,8 @@ let
>    toStr = value:
>      if true == value then "yes"
>      else if false == value then "no"
> +    # escape according to https://www.php.net/manual/en/function.parse-ini-file.php
> +    else if isString value then ''"${escape [ "\"" "\\" "$" ] value}"''

Very strange. Though I believe the escape does prevent `${x}` from being interpolated at least, which can appear anywhere in a string?

Not sure how to handle that case though, there are unfortunately some sequences that can't seem to be escaped... Another example that fails is newlines, despite the php.ini documentation implying that they're valid as-is inside quotes (see the "value concatenation" part for an example)...
