From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: replace tls cert/key options and allow removing settings from rendered main.cf
Date: Tue, 03 Jun 2025 11:38:57 +0000
Message-ID: <413427.rc2123550382@nixpkgs.nixlore.dev>
In-Reply-To: <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
References: <413427@nixpkgs.nixlore.dev> <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413427#discussion_r2123550382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -597,16 +613,58 @@ in
> [...]
> +            smtpd_tls_security_level = mkOption {
> +              type = types.enum [
> +                "none"
> +                "may"
> +                "encrypt"
> +              ];
> +              default = if config.services.postfix.config.smtpd_tls_chain_files != [ ] then "may" else "none";
> +              defaultText = "if smtpd_tls_chain_files != [ ] then may else none";

```suggestion
              defaultText = lib.literalExpression ''if config.services.postfix.config.smtpd_tls_chain_files != [ ] then "may" else "none"'';
```
otherwise it will get rendered incorrect in eg manuals
