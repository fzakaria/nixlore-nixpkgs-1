From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Fri, 21 Mar 2025 12:38:33 +0000
Message-ID: <388939.rc2007497323@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2007497323
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,530 @@
> [...]
> +            AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +            CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +          };
> +        };
> +
> +        postal-web = serviceDefaults // {
> +          serviceConfig = serviceConfigDefaults // {
> +            ExecStart = "${pkgs.postal}/bin/postal web-server";

```suggestion
            Type = "notify";
            ExecStart = "${lib.getExe pkgs.postal} web-server";
```
