From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Sat, 26 Oct 2024 12:43:13 +0000
Message-ID: <350085.rc1817845168@nixpkgs.nixlore.dev>
In-Reply-To: <350085.rc1817833673@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.rc1817833673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1817845168
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -351,14 +363,6 @@ in
> [...]
> -        StateDirectory = [
> -          "transmission"
> -          "transmission/${settingsDir}"
> -          "transmission/${incompleteDir}"
> -          "transmission/${downloadsDir}"
> -          "transmission/${watchDir}"
> -        ];
> -        StateDirectoryMode = mkDefault 750;

Yes, if it were not for backward compatibility we should drop `cfg.home` to always use `/var/lib/transmission`, and drop `downloadDirPermissions` to let `systemd` create directories with "750" (or "770" if members of the `transmission` group should be allowed to delete dangling torrent files that transmission did not delete).

Except for that, the rest of the module is not that bad (obviously I'm biased),
amongst the things that come to mind that can be improved security-wise:
1. With recent `systemd` giving access to `LoadCredential=`/`LoadCredentialEncrypted=` in `ExecStartPre=`, those should be used instead of directly using `${cfg.credentialsFile}`, as in https://github.com/NixOS/nixpkgs/blob/072f2eef83e8bd45be52ea6fdbb8ea488867a945/nixos/modules/services/misc/radicle.nix#L272-L282
2. Instead of using `BindReadOnlyPaths = [ builtins.storeDir ]`, `systemd.services.transmission.confinement` should be used to only mount transmission's closure dependencies, as in https://github.com/NixOS/nixpkgs/blob/072f2eef83e8bd45be52ea6fdbb8ea488867a945/nixos/modules/services/misc/radicle.nix#L102-L112
