From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Thu, 16 May 2024 14:19:59 +0000
Message-ID: <312187.rc1603452502@nixpkgs.nixlore.dev>
In-Reply-To: <312187.patch.e4be9b1e1dda@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev> <312187.patch.e4be9b1e1dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#discussion_r1603452502
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -138,7 +139,7 @@ in
>  
>    ###### implementation
>  
> -  config = {
> +  config = lib.mkIf config.security.shadow.enable {

```suggestion
  config = 
   let myAssert = a: if config.security.shadow.enable == false -> config.services.greetd.enable then a else throw "One of config.security.shadow or config.services.greetd must be set.";
   in
   myAssert lib.mkIf config.security.shadow.enable {
```


This is how I'd do it.

Of course, feel free to refactor.
