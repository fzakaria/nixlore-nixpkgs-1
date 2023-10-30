From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/guix: init module
Date: Mon, 30 Oct 2023 10:17:33 +0000
Message-ID: <264323.rc1375973830@nixpkgs.nixlore.dev>
In-Reply-To: <264323.patch.63955fb36bd0@nixpkgs.nixlore.dev>
References: <264323@nixpkgs.nixlore.dev> <264323.patch.63955fb36bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264323#discussion_r1375973830
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/guix-daemon.nix b/nixos/modules/services/system/guix-daemon.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pkgs,
> +  lib,
> +  ...
> +}: let
> +  cfg = config.guix;
> +in {
> +  options = with lib; {
> +    guix = {

This can probably be flattend down, as I'm assuming you're not planning to make options outside of `guix`?

```suggestion
  options.guix = with lib; {
```
