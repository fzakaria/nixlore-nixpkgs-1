From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.cli.escapeShellArg{,s}: Only escape when necessary
Date: Sun, 11 Aug 2024 13:56:49 +0000
Message-ID: <333744.rc1712992568@nixpkgs.nixlore.dev>
In-Reply-To: <333744.rc1712715399@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev> <333744.rc1712715399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744#discussion_r1712992568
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

Oh, joy… 🫠

I believe Nix uses `std::regex`; no idea how that interacts with locales, but `[:alnum:]` seems reasonable to me. If you could add some tests for Unicode edge‐cases that’d be great assurance.
