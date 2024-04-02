From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add parseLinuxConfig, linuxManualConfig: refactor readConfig
Date: Tue, 02 Apr 2024 17:55:54 +0000
Message-ID: <299926.rc1548324822@nixpkgs.nixlore.dev>
In-Reply-To: <299926.patch.aeba52edc861@nixpkgs.nixlore.dev>
References: <299926@nixpkgs.nixlore.dev> <299926.patch.aeba52edc861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299926#discussion_r1548324822
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1149,6 +1150,68 @@ rec {
> [...]
> +    parseConfigLineUnquoted =
> +      line:
> +      let
> +        parsed = match "(CONFIG_[^=]+)=(.*)$" line;
> +      in
> +      assert assertMsg (parsed != null) "failed to parse kernel config line '${line}'";
> +      nameValuePair (elemAt parsed 0) (elemAt parsed 1);
> +    removeQuote =

Does kconfig not distinguish between `CONFIG_FOO=m` and `CONFIG_FOO=“m”`?
