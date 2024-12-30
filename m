From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 30 Dec 2024 00:47:39 +0000
Message-ID: <332296.rc1899226591@nixpkgs.nixlore.dev>
In-Reply-To: <332296.rc1898959424@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.rc1898959424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1899226591
X-GitHub-Login: mrene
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

While I can get it to compile on aarch64-darwin with the latest apple sdks, it doesn't function correctly (it uses a bogus setsockopt argument when binding to the backbone interface, and it depends on avahi or dns-sd for mdns). 

Would it be preferred to be marked as broken on non-linux while defining platforms as `unix`?
