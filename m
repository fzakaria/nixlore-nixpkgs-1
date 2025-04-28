From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 28 Apr 2025 18:41:22 +0000
Message-ID: <262427.rc2064297085@nixpkgs.nixlore.dev>
In-Reply-To: <262427.rc2063291360@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.rc2063291360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2064297085
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,549 @@
> [...]
> +  args = concatStringsSep " " (
> +    [
> +      "-U ${cfg.userStoragePath}"
> +      "-P ${cfg.pluginPath}"
> +      "--strict-plugin-resolution"
> +    ]
> +    ++ optionals cfg.allowInsecure [ "-I" ]
> +  );

Moved into the services' exec statements.
