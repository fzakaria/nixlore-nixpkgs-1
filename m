From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 29 Sep 2025 12:56:28 +0000
Message-ID: <423867.rc2387862168@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2375597706@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2375597706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2387862168
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,744 @@
> [...]
> +    CacheDirectory = "dawarich";
> +    CacheDirectoryMode = "0750";
> +    # State directory and mode
> +    StateDirectory = "dawarich";
> +    StateDirectoryMode = "0750";
> +    # Logs directory and mode
> +    LogsDirectory = "dawarich";
> +    LogsDirectoryMode = "0750";

Afaict `XXXDirectory` options do not have a default value, and `XXXDirectoryMode` default to `0755`, as per `systemd.exec(5)` (emphasis mine):
>RuntimeDirectoryMode=, StateDirectoryMode=, CacheDirectoryMode=, LogsDirectoryMode=, ConfigurationDirectoryMode=
>    Specifies the access mode of the directories specified in RuntimeDirectory=, StateDirectory=, CacheDirectory=,
>    LogsDirectory=, or ConfigurationDirectory=, respectively, as an octal number. **Defaults to 0755**. See "Permissions" in
>    path_resolution(7) for a discussion of the meaning of permission bits.
