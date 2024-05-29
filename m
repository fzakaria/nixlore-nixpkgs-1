From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Wed, 29 May 2024 03:26:53 +0000
Message-ID: <314058.rc1618131592@nixpkgs.nixlore.dev>
In-Reply-To: <314058.rc1617635635@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev> <314058.rc1617635635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#discussion_r1618131592
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-def.section.md b/nixos/doc/manual/development/option-def.section.md
> @@ -123,3 +123,29 @@ they were declared in separate modules. This can be done using
> [...]
> +`swapDevices`, while another module can define that for every element of the list
> +of `swapDevices`, `swapDevices.*.options` list should have a particular value. This
> +can be done using `mkForAllValues`:
> +
> +```nix
> +{
> +  swapDevices = mkForAllValues {
> +    options = mkDefault [ /* ... */ ];

I'd be worried about the home directory example because, as implemented, it uses the value of one attribute in a `mkIf` used to compute another. This is doable with `mkForAllValues` as well but there is some subtlety to it and I don't want that to distract.

Is the issue with `swapDevices.*.options` just the word `options`? Can we take `swapDevices.*.discardPolicy` instead, or something? Or how about `services.wordpress.sites.<name>.uploadsDir`, if we want to showcase the parameter? (I'm leaning toward both.)
