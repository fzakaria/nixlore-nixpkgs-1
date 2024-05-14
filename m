From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: drop replication_mode setting
Date: Tue, 14 May 2024 22:57:32 +0000
Message-ID: <309643.rc1600760645@nixpkgs.nixlore.dev>
In-Reply-To: <309643.patch.aa64bb27bab9@nixpkgs.nixlore.dev>
References: <309643@nixpkgs.nixlore.dev> <309643.patch.aa64bb27bab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309643#discussion_r1600760645
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -71,6 +64,24 @@ in
> [...]
> +    assertions = [
> +      # We removed our module-level default for replication_mode. If a user upgraded
> +      # to garage 1.0.0 while relying on the module-level default, they would be left
> +      # with a config which evaluates and builds, but then garage refuses to start
> +      # because either replication_factor or replication_mode is required.
> +      # This assertion can be removed in NixOS 24.11, when all users have been warned once.
> +      {
> +        assertion = (cfg.settings ? replication_factor || cfg.settings ? replication_mode) || lib.versionOlder cfg.package "1.0.0";

This should be
```suggestion
        assertion = (cfg.settings ? replication_factor || cfg.settings ? replication_mode) || lib.versionOlder cfg.package.version "1.0.0";
```
