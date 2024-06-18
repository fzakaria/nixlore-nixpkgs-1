From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option to inhibit going to sleep
Date: Tue, 18 Jun 2024 13:46:31 +0000
Message-ID: <296691.rc1644499387@nixpkgs.nixlore.dev>
In-Reply-To: <296691.patch.a8038698d3fc@nixpkgs.nixlore.dev>
References: <296691@nixpkgs.nixlore.dev> <296691.patch.a8038698d3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296691#discussion_r1644499387
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -292,7 +304,14 @@ in
> [...]
>              extraOptions = concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
> -            resticCmd = "${backup.package}/bin/restic${extraOptions}";
> +            inhibitCmd = concatStringsSep " " [
> +              "${pkgs.systemd}/bin/systemd-inhibit"
> +              "--mode='block'"
> +              "--who='restic'"
> +              "--what='sleep'"
> +              "--why='Scheduled backup ${name}' "

```suggestion
              "--why=${escapeShellArg "Scheduled backup ${name}"} "
```

The module isn't great at escaping `name` but we should make sure that it doesn't spill over from `systemd-inhibit`s args parsing here.
