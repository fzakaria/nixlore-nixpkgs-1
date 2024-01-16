From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Tue, 16 Jan 2024 09:22:46 +0000
Message-ID: <275730.rc1453145399@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1452820284@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1452820284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1453145399
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,78 @@
> [...]
> +      after = [ "network.target" ];
> +      before = [ "nss-lookup.target" ];
> +      wants = [ "nss-lookup.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +  };
> +
> +  meta.buildDocsInSandbox = false;

Because I'm using pkgs.ctrld.version in settings.description.
