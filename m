From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opengfw: init at 0.4.0 (+NixOS module)
Date: Wed, 03 Apr 2024 15:08:18 +0000
Message-ID: <290008.rc1549937473@nixpkgs.nixlore.dev>
In-Reply-To: <290008.patch.86ae0fca93f4@nixpkgs.nixlore.dev>
References: <290008@nixpkgs.nixlore.dev> <290008.patch.86ae0fca93f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290008#discussion_r1549937473
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opengfw.nix b/nixos/modules/services/networking/opengfw.nix
> @@ -0,0 +1,360 @@
> [...]
> +  rules =
> +    if cfg.rules != [ ]
> +    then format.generate "opengfw-rules.yaml" cfg.rules
> +    else cfg.rulesFile;
> +in
> +{
> +  options.services.opengfw = {
> +    enable = lib.mkEnableOption (mdDoc "A flexible, easy-to-use, open source implementation of GFW on Linux.");

```suggestion
    enable = lib.mkEnableOption "OpenGFW, A flexible, easy-to-use, open source implementation of GFW on Linux";
```

`mdDoc` is no longer needed. Please remove them all. Also

https://github.com/NixOS/nixpkgs/blob/383dbcec8c6d03c35a91f93e9e90c7980b9de025/lib/options.nix#L91-L105
