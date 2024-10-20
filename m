From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sun, 20 Oct 2024 16:35:34 +0000
Message-ID: <332296.rc1807886710@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1807886710
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  meta = with lib; {
> +    description = "A Thread border router for POSIX-based platforms";
> +    homepage = "https://github.com/openthread/ot-br-posix";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ mrene ];
> +    mainProgram = "ot-ctl";
> +    platforms = platforms.linux;
> +  };

`meta = with lib;` is an anti-pattern.

```suggestion
  meta = {
    description = "A Thread border router for POSIX-based platforms";
    homepage = "https://github.com/openthread/ot-br-posix";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ mrene ];
    mainProgram = "ot-ctl";
    platforms = lib.platforms.linux;
  };
```

Also, can I confirm that this is linux-only and cannot run on darwin or BSD?
