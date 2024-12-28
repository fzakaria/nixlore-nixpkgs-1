From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sat, 28 Dec 2024 17:58:54 +0000
Message-ID: <332296.rc1898959424@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1898959424
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  meta = {
> +    description = "Thread border router for POSIX-based platforms";
> +    homepage = "https://github.com/openthread/ot-br-posix";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ mrene ];
> +    mainProgram = "ot-ctl";
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.unix;
```

If upstream claims that it supports POSIX, we should let it run on all POSIX systems, not just linux.
