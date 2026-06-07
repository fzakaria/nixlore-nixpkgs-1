From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrive: init at 1.6.0
Date: Sun, 07 Jun 2026 12:24:12 +0000
Message-ID: <521762.rc3369337564@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3369337564
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260607122412.zcumr8jIbz5V7b14-XcI7-3AV2wzhbro1NQnxsNsxTU@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,271 @@
> [...]
> +        cmake
> +        python3
> +      ]
> +      ++ lib.optionals stdenv.hostPlatform.isLinux [
> +        autoPatchelfHook
> +        writableTmpDirAsHomeHook
> +      ]
> +      ++ lib.optional stdenv.hostPlatform.isDarwin writableTmpDirAsHomeHook;

Maybe we should just add it unconditionally?
