From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Tue, 24 Oct 2023 13:36:36 +0000
Message-ID: <263132.rc1370168048@nixpkgs.nixlore.dev>
In-Reply-To: <263132.patch.81f38bc2c3c8@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev> <263132.patch.81f38bc2c3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132#discussion_r1370168048
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/bitcraze.nix b/nixos/modules/hardware/bitcraze.nix
> @@ -0,0 +1,23 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.udev.packages = [ pkgs.bitcraze-udev-rules ];
> +    users.groups.plugdev = { };
> +  };

Consider adding yourself as maintainer of the module as well. That way, you'll be (or at least should be) pinged on changes.

```suggestion
  };
  
  meta.maintainers = [ vbruegge ];
```
