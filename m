From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Tue, 28 May 2024 17:02:23 +0000
Message-ID: <314058.rc1617635635@nixpkgs.nixlore.dev>
In-Reply-To: <314058.patch.d376fb3c70f4@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev> <314058.patch.d376fb3c70f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#discussion_r1617635635
X-GitHub-Login: roberth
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

`options` is potentially very confusing here. Maybe an alternative example is to change the way home directories are created for all normal users?
That also showcases the parameter, in combination with module parameters, which may also not be obvious how those would interact otherwise.
