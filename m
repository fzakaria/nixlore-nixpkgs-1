From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: 2.7.0 -> 2.8.0
Date: Tue, 14 Jan 2025 14:03:31 +0000
Message-ID: <372324.rc1914867706@nixpkgs.nixlore.dev>
In-Reply-To: <372324.patch.66639d6a7e3a@nixpkgs.nixlore.dev>
References: <372324@nixpkgs.nixlore.dev> <372324.patch.66639d6a7e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372324#discussion_r1914867706
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
> @@ -18,21 +18,43 @@
> [...]
>    patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
>  
>    mixNixDeps = import ./mix.nix {
>      inherit beamPackages lib;
>      overrides = final: prev: {
> +      phoenix = beamPackages.buildMix {
> +        name = "phoenix";
> +        version = "v1.7.14-websocket-headers";

```suggestion
        version = "1.7.14-websocket-headers";
```
Version must start with a digit. (Unless this policy does not apply to "internal" packages)
