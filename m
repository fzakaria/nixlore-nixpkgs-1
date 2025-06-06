From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 18:11:27 +0000
Message-ID: <414553.rc2132645259@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.1fc7dddb9af2@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.1fc7dddb9af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2132645259
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libflowmanager/package.nix b/pkgs/by-name/li/libflowmanager/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = with lib; {
> +    description = "Library for assigning network packets to flows based on the standard 5-tuple";
> +    homepage = "https://github.com/LibtraceTeam/libflowmanager";
> +    changelog = "https://github.com/LibtraceTeam/libflowmanager/releases/tag/${finalAttrs.version}";
> +    license = licenses.lgpl3Plus;
> +    maintainers = with maintainers; [ felbinger ];
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Library for assigning network packets to flows based on the standard 5-tuple";
    homepage = "https://github.com/LibtraceTeam/libflowmanager";
    changelog = "https://github.com/LibtraceTeam/libflowmanager/releases/tag/${finalAttrs.version}";
    license = lib.licenses.lgpl3Plus;
    maintainers = with lib.maintainers; [ felbinger ];
    platforms = lib.platforms.unix;
  };
```
