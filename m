From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Tue, 16 Jan 2024 23:51:34 +0000
Message-ID: <275730.rc1454217796@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1454217796
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,79 @@
> [...]
> +      after = [ "network.target" ];
> +      before = [ "nss-lookup.target" ];
> +      wants = [ "nss-lookup.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +  };
> +
> +  meta.maintainers = [ arthsmn ];

```suggestion
  meta.maintainers = with maintainers; [ arthsmn ];
```
