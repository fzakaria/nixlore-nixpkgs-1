From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow setting a name for Azure VHD images
Date: Sun, 23 Jun 2024 13:52:10 +0000
Message-ID: <321813.rc1650081265@nixpkgs.nixlore.dev>
In-Reply-To: <321813.patch.6ad7e1563fd0@nixpkgs.nixlore.dev>
References: <321813@nixpkgs.nixlore.dev> <321813.patch.6ad7e1563fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321813#discussion_r1650081265
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -8,6 +8,11 @@ in
>    imports = [ ./azure-common.nix ];
>  
>    options = {
> +    virtualisation.azureImage.name = mkOption {
> +      type = types.str;
> +      description = "The name of the generated derivation";

```suggestion
      description = "The name of the generated image file";
```

The derivation name doesn't change here.
