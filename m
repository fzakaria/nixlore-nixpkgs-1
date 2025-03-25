From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 25 Mar 2025 11:26:15 +0000
Message-ID: <388939.rc2011890188@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2007497323@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2007497323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2011890188
X-GitHub-Login: MatthieuBarthel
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

I had to replace `eval` by `exec` in the postal executable (done in the package), this avoids to create a sub-process and puma now works with systemd-notify. I checked the other services and they don't support it, seems good to me.
