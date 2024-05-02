From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencflite: add alias in darwin-aliases.nix
Date: Thu, 02 May 2024 21:42:56 +0000
Message-ID: <308606.rc1588451115@nixpkgs.nixlore.dev>
In-Reply-To: <308606.patch.d288c747d058@nixpkgs.nixlore.dev>
References: <308606@nixpkgs.nixlore.dev> <308606.patch.d288c747d058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308606#discussion_r1588451115
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
> @@ -51,6 +51,10 @@ mapAliases ({
>  
>    builder = throw "'darwin.builder' has been changed and renamed to 'darwin.linux-builder'. The default ssh port is now 31022. Please update your configuration or override the port back to 22. See https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder"; # added 2023-07-06
>  
> +  ### O ###
> +
> +  opencflite = throw "'darwin.opencflite' has been renamed to 'opencflite'"; # added 2024-05-02

Instead of throwing, would it be better to use alias it to `pkgs.opencflite`?

```suggestion
  opencflite = pkgs.opencflite; # added 2024-05-02
```
