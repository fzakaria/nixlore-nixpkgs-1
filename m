From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Fri, 10 Jul 2026 15:05:54 +0000
Message-ID: <521762.rc3559925838@nixpkgs.nixlore.dev>
In-Reply-To: <521762.rc3397732459@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.rc3397732459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3559925838
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260710150554.6Ym6NB8PC9HUkaHMgmhw9T76SZ9LPUHq60lKs17zMMQ@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,285 @@
> [...]
> +        writableTmpDirAsHomeHook
> +      ]
> +      ++ lib.optionals stdenv.hostPlatform.isLinux [
> +        autoPatchelfHook
> +      ];
> +
> +      buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
> +        map lib.getLib [

I haven't had time to look into it, sorry. You can restrict the supported platforms to darwin for the time being and leave fixing the linux build for a follow up PR.
