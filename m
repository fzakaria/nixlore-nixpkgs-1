From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Mon, 11 Mar 2024 22:20:43 +0000
Message-ID: <286184.rc1520494131@nixpkgs.nixlore.dev>
In-Reply-To: <286184.rc1520095544@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.rc1520095544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1520494131
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -1,19 +1,91 @@
> [...]
> +   *
> +   * Dovecot is sometimes touchy about strings being quoted, so this only
> +   * quotes the string when it is actually needed.
> +   */
> +  escapeDovecotString = string:
> +    let
> +      escapedString = escape ["\\" "\""] string;
> +    in   if match ''[[:space:]]*<.*|.*[[:space:]#"\].*|'' string != null

No, the regexp works just fine.

The following Nix configuration:
```nix
{
    # …
    services.dovecot2.pluginSettings = {
         test_backslash = "\\";                    # → "\\\\"
         test_comment = "a#b";                     # → "a#b"
         test_empty = "";                          # → ""
         test_multiline = " a a \n  b b \n c c ";  # → " a a  \\\n  b b  \\\n c c "
         test_multiline_trailing = "a\nb\nc\n\n";  # → "a \\\nb \\\nc"
         test_quote = "\"";                        # → "\\""
         test_space = " ";                         # → " "
         test_unquoted = "abc";                    # → abc
    };
}
```
Results, using the submitted regexp, in the following Dovecot configuration:
```
plugin {
    test_backslash = "\\"
    test_comment = "a#b"
    test_empty = ""
    test_multiline = " a a  \
      b b  \
     c c "
    test_multiline_trailing = "a \
    b \
    c"
    test_quote = "\""
    test_space = " "
    test_unquoted = abc
}
```
The condition `if match ''[[:space:]]*<.*|.*[[:space:]#"\\].*|^$'' string != null` also appears to work.
