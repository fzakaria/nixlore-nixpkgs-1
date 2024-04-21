From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Sun, 21 Apr 2024 21:26:08 +0000
Message-ID: <305132.rc1573922637@nixpkgs.nixlore.dev>
In-Reply-To: <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1573922637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -0,0 +1,261 @@
> [...]
> +        options = {
> +          site_url = mkOption {
> +            type = types.str;
> +            description = "Site URL. Used in emails, to build URLs for logging in, logging out, build URL for upload endpoint for web workers, to include scripts etc.";
> +          };
> +          admin = mkOption {
> +            type = types.str;
> +            description = "UIDs (as per the configured saml_uid_attribute) of FileSender administrators. Accounts with these UIDs can access the Admin page through the web UI. Separate multiple addresses with a comma (',').";

```suggestion
            description = ''
              UIDs (as per the configured saml_uid_attribute) of FileSender administrators.
              Accounts with these UIDs can access the Admin page through the web UI.
            '';
```
if github is already wrapping the line, it is a good indication that it is to long
