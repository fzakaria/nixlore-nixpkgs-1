From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Fri, 09 Aug 2024 21:07:27 +0000
Message-ID: <332719.rc1712205202@nixpkgs.nixlore.dev>
In-Reply-To: <332719.patch.4620067d79ee@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev> <332719.patch.4620067d79ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#discussion_r1712205202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -0,0 +1,174 @@
> [...]
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +          TimeoutSec = "90s";
> +
> +          # When we have an immutable /etc we cannot write the files directly
> +          # to /etc so we write it to a different directory and symlink them
> +          # into /etc.
> +          ExecStart = "${cfg.package}/bin/userborn ${userbornConfigJson} ${passwordFilesLocation}";

```suggestion
          ExecStart = "${lib.getExe cfg.package} ${userbornConfigJson} ${passwordFilesLocation}";
```
