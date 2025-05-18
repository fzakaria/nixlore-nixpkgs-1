From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: allow changing default home directory
Date: Sun, 18 May 2025 10:31:14 +0000
Message-ID: <357962.rc2094471482@nixpkgs.nixlore.dev>
In-Reply-To: <357962.patch.6f7d7cf76fb0@nixpkgs.nixlore.dev>
References: <357962@nixpkgs.nixlore.dev> <357962.patch.6f7d7cf76fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357962#discussion_r2094471482
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -753,6 +753,14 @@ in
>        '';
>      };
>  
> +    users.defaultHome = mkOption {

I think that the name is a bit missleading, if I saw `defaultHome` I thought that would apply to all system users and not just normal users. Perhaps we can use the same naming that `defaultUserShell` does. So it might look more like:
```suggestion
    users.defaultUserHome = mkOption {
```
