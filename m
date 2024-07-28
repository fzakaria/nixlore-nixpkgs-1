From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 28 Jul 2024 22:07:53 +0000
Message-ID: <330708.rc1694345740@nixpkgs.nixlore.dev>
In-Reply-To: <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1694345740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +
> +      # Remote API settings for spell and grammar checking.
> +      # These are the settings of external (remote) spellchecker and grammar checker services. Currently LanguageTool and Duden Korrekturserver APIs are supported, you can
> +      # set either of them. By default they are disabled. To turn the support on, please set "enabled" property to true. It works with self hosted or cloud services, free
> +      # and premium as well. The "base_url" may be https://api.languagetoolplus.com/v2 if the cloud version of LanguageTool is used. Please note that your data in the
> +      # document e.g. the text part of it will be sent to the cloud API. Please read the respective privacy policies, e.g. https://languagetool.org/legal/privacy.
> +      languagetool = {
> +        enabled = lib.mkEnableOption ''Remote Spell and Grammar Checker'';

```suggestion
        enabled = lib.mkEnableOption "Remote Spell and Grammar Checker";
```
Please use single quotes for all similar short mkEnableOption and description
