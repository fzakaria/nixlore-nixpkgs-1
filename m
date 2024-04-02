From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add parseLinuxConfig, linuxManualConfig: refactor readConfig
Date: Tue, 02 Apr 2024 17:53:23 +0000
Message-ID: <299926.rc1548321835@nixpkgs.nixlore.dev>
In-Reply-To: <299926.patch.aeba52edc861@nixpkgs.nixlore.dev>
References: <299926@nixpkgs.nixlore.dev> <299926.patch.aeba52edc861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299926#discussion_r1548321835
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1149,6 +1150,68 @@ rec {
> [...]
> +    relaxed ? false,
> +  }:
> +
> +  let
> +    inherit (lib) assertMsg nameValuePair listToAttrs;
> +    rawLines = splitString "\n" configText;
> +    nonEmptyLines = filter (line: line != "") rawLines;
> +    configLines = filter (line: !(hasPrefix "#" line)) nonEmptyLines;

What if a comment line starts with whitespace, is that legal in a kconfig?
