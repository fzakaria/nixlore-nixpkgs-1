From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/urlwatch: init module
Date: Mon, 07 Jul 2025 20:52:52 +0000
Message-ID: <423275.rc2190993450@nixpkgs.nixlore.dev>
In-Reply-To: <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
References: <423275@nixpkgs.nixlore.dev> <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423275#discussion_r2190993450
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/urlwatch.nix b/nixos/modules/services/monitoring/urlwatch.nix
> @@ -0,0 +1,83 @@
> [...]
> +        StateDirectoryMode = "0700";
> +      };
> +      startAt = cfg.startAt;
> +      script = ''
> +        ${lib.getExe cfg.package} --urls ${urlsFile} --config ${configurationFile} --cache $STATE_DIRECTORY/cache
> +      '';
> +    };
> +  };

You must also set yourself as a module maintainer
