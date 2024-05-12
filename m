From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 01:00:33 +0000
Message-ID: <305538.rc1597529961@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597529961
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,607 @@
> [...]
> +    {
> +      options = {
> +        cmd = mkOption {
> +          type = listOf str;
> +          description = "The command (with options) to spawn as a child process. This string argument is required.";
> +          example = literalExpression ''
> +            ["imapd" "-s"]
> +          '';

Can you explain more about what this does?

```suggestion
          description = "Command (with arguments) to spawn as a child process.";
          example = literalExpression ''
            [ "imapd" "-s" ]
          '';
```
