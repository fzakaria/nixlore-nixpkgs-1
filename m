From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: restrict media filesystem permissions
Date: Tue, 10 Dec 2024 17:04:16 +0000
Message-ID: <361627.rc1878487087@nixpkgs.nixlore.dev>
In-Reply-To: <361627.patch.fd21ef2a65f3@nixpkgs.nixlore.dev>
References: <361627@nixpkgs.nixlore.dev> <361627.patch.fd21ef2a65f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361627#discussion_r1878487087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -353,6 +354,21 @@ in
> [...]
>  
> +    systemd.tmpfiles.settings = {
> +      immich = {
> +        # Redundant to the `UMask` service config setting on new installs, but installs made in
> +        # early 24.11 created world-readable media storage by default, which is a privacy risk. This
> +        # fixes those installs.
> +        "${cfg.mediaLocation}" = {
> +          d = {

```suggestion
          e = {
```
doesn't create the directory automatically. Otherwise we'd have to update the option description of `mediaLocation`.
