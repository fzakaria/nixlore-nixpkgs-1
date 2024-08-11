From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.cli.escapeShellArg{,s}: Only escape when necessary
Date: Sun, 11 Aug 2024 09:16:35 +0000
Message-ID: <333744.rc1712945275@nixpkgs.nixlore.dev>
In-Reply-To: <333744.rc1712715399@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev> <333744.rc1712715399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744#discussion_r1712945275
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1080,6 +1080,67 @@ rec {
> [...]
> +    escapeBashArg "foobar"
> +    => "foobar"
> +    ```
> +
> +    :::
> +  */
> +  escapeBashArg = arg:
> +    if match ".*[]\\[\"'[:space:]\\\\#$&(){}<>|;*?=!~].*" arg == null

Will that work? Nix strings don't natively support Unicode, and regex handling is dedicated to the native C++ library with platform-specific behaviour(!), so I wonder how it will behave. In principle it sounds good to me, though.

(Also something something locales maybe?)
