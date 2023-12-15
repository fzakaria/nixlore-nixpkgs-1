From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: add Guix home support
Date: Fri, 15 Dec 2023 06:05:12 +0000
Message-ID: <274192.rc1427588645@nixpkgs.nixlore.dev>
In-Reply-To: <274192.patch.b7ece537bb39@nixpkgs.nixlore.dev>
References: <274192@nixpkgs.nixlore.dev> <274192.patch.b7ece537bb39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274192#discussion_r1427588645
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -262,20 +270,31 @@ in
>        # ephemeral setups where only certain part of the filesystem is
>        # persistent (e.g., "Erase my darlings"-type of setup).
>        system.userActivationScripts.guix-activate-user-profiles.text = let
> +        guixProfile = profile: "${cfg.stateDir}/guix/profiles/per-user/\${USER}/${profile}";
> +        linkProfile = profile: location: let
> +          userProfile = guixProfile profile;
> +        in ''
> +          [ -d "${userProfile}" ] && [ -L "${location}" ] || ln -sf "${userProfile}" "${location}"

```suggestion
          [ -d "${userProfile}" ] && ln -sfn "${userProfile}" "${location}"
```
Testing that `${location}` is a symlink does ensure `ln` won’t fail, but it will silently allow a broken or changed symlink to keep existing. `-n` prevents `ln` from dereferencing `${location}` during creation and ensures that the symlink will always be correctly recreated during activation.
