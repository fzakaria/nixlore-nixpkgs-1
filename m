From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: init replaceString
Date: Wed, 28 May 2025 15:59:43 +0000
Message-ID: <411547.rc2112255476@nixpkgs.nixlore.dev>
In-Reply-To: <411547.patch.b3b0fd266bbe@nixpkgs.nixlore.dev>
References: <411547@nixpkgs.nixlore.dev> <411547.patch.b3b0fd266bbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411547#discussion_r2112255476
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -332,6 +332,41 @@ rec {
> [...]
> +    `from`
> +    : The string to be replaced
> +
> +    `to`
> +    : The string to replace with
> +
> +    `s`
> +    : The original string where replacements will be made

Right now, this function uses unconditional eta reduction, avoiding mentioning `s` and having it be implicit from `builtins.replaceStrings` function signature. Following @fricklerhandwerk, I prefer the more explicit `s: replaceStrings [ from ] [ to ] s` variant as it's easier to document and understand, but this is a preference not a CR note.
