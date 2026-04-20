From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Mon, 20 Apr 2026 11:56:08 +0000
Message-ID: <473285.rc3110421082@nixpkgs.nixlore.dev>
In-Reply-To: <473285.rc2816576912@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.rc2816576912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r3110421082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260420115608.y7rtGFdxIMVzOoNhsTKG6lz3Sl1M9qHj6Bxu-aI0yTI@z>

> diff --git a/nixos/modules/services/web-apps/jelu.nix b/nixos/modules/services/web-apps/jelu.nix
> @@ -0,0 +1,188 @@
> [...]
> +      spring.datasource = {
> +        url = "jdbc:sqlite:${cfg.dataDir}/database/jelu.db";
> +        driver-class-name = "org.sqlite.JDBC";
> +        username = "jelu_user"; # Default from Jelu docs
> +        password = "mypass1234"; # Default from Jelu docs
> +      };
> +      spring.jpa.database-platform = "org.hibernate.community.dialect.SQLiteDialect";
> +    };

They are already a submodule but you probably mean we should move the default inside the submodule options to make the doc clearer.
