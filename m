From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsql-tools: init at 2.0.6
Date: Tue, 01 Jul 2025 07:10:00 +0000
Message-ID: <421399.rc2176608100@nixpkgs.nixlore.dev>
In-Reply-To: <421399.patch.6533b5488ea7@nixpkgs.nixlore.dev>
References: <421399@nixpkgs.nixlore.dev> <421399.patch.6533b5488ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421399#discussion_r2176608100
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    homepage = "https://github.com/microsoft/pgsql-tools";
> +    description = "PostgreSQL tools service is a backend service for PostgreSQL server tools, offering features such as connection management, query execution with result set handling, and language service support via the VS Code protocol.";
> +    changelog = "https://github.com/microsoft/pgsql-tools/releases";
> +    license = with licenses; [ mit ];
> +    platforms = lib.platforms.linux;
> +    maintainers = with maintainers; [ rutgerdj ];
> +    mainProgram = "ossdbtoolsservice_main";
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/microsoft/pgsql-tools";
    description = "Backend service for PostgreSQL server tools, offering features such as connection management, query execution with result set handling, and language service support via the VS Code protocol";
    changelog = "https://github.com/microsoft/pgsql-tools/releases/tag/${finalAttrs.src.tag}";
    license = with lib.licenses; [ mit ];
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ rutgerdj ];
    mainProgram = "ossdbtoolsservice_main";
  };
```
