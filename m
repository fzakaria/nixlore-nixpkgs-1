From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 18:23:18 +0000
Message-ID: <414553.rc2132661313@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.aa60bfcd1678@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.aa60bfcd1678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2132661313
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wandio/package.nix b/pkgs/by-name/wa/wandio/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = with lib; {
> +    description = "C library for simple and efficient file IO";
> +    homepage = "https://github.com/LibtraceTeam/wandio";
> +    changelog = "https://github.com/LibtraceTeam/wandio/releases/tag/${finalAttrs.version}";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ felbinger ];
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "C library for simple and efficient file IO";
    homepage = "https://github.com/LibtraceTeam/wandio";
    changelog = "https://github.com/LibtraceTeam/wandio/releases/tag/${finalAttrs.version}";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ felbinger ];
    platforms = lib.platforms.unix;
  };
```
