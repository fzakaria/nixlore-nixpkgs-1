From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Thu, 21 Nov 2024 16:44:01 +0000
Message-ID: <357830.rc1852497400@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852369878@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852369878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1852497400
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +  # Run the service as a dynamic user if the user and group have not been set
> +  isDynamicUser = with cfg; (user == "omnom") && (group == "omnom");
> +in
> +{
> +  options = {
> +    services.omnom = {
> +      enable = lib.mkEnableOption "the omnom webpage bookmarking and snapshotting service.";

From [mkEnableOption's definition](https://github.com/NixOS/nixpkgs/blob/cd2105ad62ea72b08ca149379767f3df7c14ead9/lib/options.nix#L103), the description is:

```nix
description = "Whether to enable ${name}.";
```

So you're correct about the extra dot, here, but I don't see anything wrong about having the description be `Whether to enabled the omnom ... service.`

> and all other descriptions

For `mkOption`, we don't have to remove the dot.
