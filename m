From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reqable: init at 2.33.8
Date: Mon, 14 Apr 2025 06:57:26 +0000
Message-ID: <398468.rc2041524421@nixpkgs.nixlore.dev>
In-Reply-To: <398468.patch.fc22dce55259@nixpkgs.nixlore.dev>
References: <398468@nixpkgs.nixlore.dev> <398468.patch.fc22dce55259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398468#discussion_r2041524421
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    runHook preInstall
> +
> +    cp -r usr $out
> +    substituteInPlace $out/share/applications/reqable.desktop \
> +      --replace-fail "/usr/share/reqable/" ""
> +
> +    runHook postInstall
> +  '';

Why did you edit the installPhase? Does the Makefile not have an `install` target?
