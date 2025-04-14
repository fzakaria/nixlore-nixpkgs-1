From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Mon, 14 Apr 2025 17:35:04 +0000
Message-ID: <394028.rc2042610416@nixpkgs.nixlore.dev>
In-Reply-To: <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2042610416
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -122,47 +192,35 @@ in
> [...]
> +        '';
> +      };
>      };
>    };
>  
>    ###### implementation
>  
>    config = {

A few things, `lib.mkIf` does not work with lists (`[ ]`), and you can just wrap the whole config with `lib.mkIf cfg.enable`.

```nix
  config = lib.mkIf cfg.enable {
    environment = {
      etc = selectedBrowserConfig;

      systemPackages = lib.optionals (cfg.package != null) [ cfg.package ];
    };
  };
```

This is better.
