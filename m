From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 09 Feb 2024 22:56:38 +0000
Message-ID: <275730.rc1484875523@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1478506328@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1478506328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1484875523
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ctrld.nix b/nixos/tests/ctrld.nix
> @@ -0,0 +1,21 @@
> [...]
> +      services.ctrld.enable = true;
> +    };
> +  };
> +
> +  # https://github.com/Control-D-Inc/ctrld#basic-run-mode
> +  testScript = ''
> +    client.wait_for_unit("ctrld")
> +    client.wait_until_succeeds("dig verify.controld.com @client +short")

Done.
