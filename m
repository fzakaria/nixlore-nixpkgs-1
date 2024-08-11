From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.cli.escapeShellArg{,s}: Only escape when necessary
Date: Sun, 11 Aug 2024 13:52:49 +0000
Message-ID: <333744.rc1712991803@nixpkgs.nixlore.dev>
In-Reply-To: <333744.rc1712715399@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev> <333744.rc1712715399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744#discussion_r1712991803
X-GitHub-Login: Gabriella439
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

Part of the reason I suggested using `[:alnum:]` is because I think that will be more robust in the presence of locales.  Keep in mind that in a bracket expression `a-z` is also locale-sensitive and provides fewer guarantees about what it actually matches:

> Within a bracket expression, a range expression consists of two characters separated by a hyphen. It matches any single character that sorts between the two characters, inclusive. In the default C locale, the sorting sequence is the native character order; for example, ‘[a-d]’ is equivalent to ‘[abcd]’. In other locales, the sorting sequence is not specified, and ‘[a-d]’ might be equivalent to ‘[abcd]’ or to ‘[aBbCcDd]’, or it might fail to match any character, or the set of characters that it matches might be erratic, or it might be invalid

Source: [Character Classes and Bracket Expressions](https://www.gnu.org/software/grep/manual/html_node/Character-Classes-and-Bracket-Expressions.html)
