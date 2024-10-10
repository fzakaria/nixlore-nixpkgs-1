From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/renovate: init
Date: Thu, 10 Oct 2024 23:07:49 +0000
Message-ID: <318384.rc1796201390@nixpkgs.nixlore.dev>
In-Reply-To: <318384.patch.0adb3b8033b4@nixpkgs.nixlore.dev>
References: <318384@nixpkgs.nixlore.dev> <318384.patch.0adb3b8033b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318384#discussion_r1796201390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
> @@ -0,0 +1,153 @@
> [...]
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        UMask = "0077";
> +      };
> +
> +      script = ''
> +        ${lib.concatStringsSep "\n" (
> +          builtins.map (name: "export ${name}=$(systemd-creds cat 'SECRET-${name}')") (

Wouldn't it be easier to use EnvironmentFile instead?
