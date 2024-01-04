From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Thu, 04 Jan 2024 05:43:33 +0000
Message-ID: <272895.rc1441361174@nixpkgs.nixlore.dev>
In-Reply-To: <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1441361174
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      mv build/ $out/site
> +    '';
> +  };
> +
> +  installPhase = ''
> +      runHook preInstall
> +
> +      wrapProgram  $out/bin/vencorddesktop \

Probably a copy-paste error?
```suggestion
      wrapProgram  $out/bin/wg-access-server \
```

Also, move the wrapping to postInstall, to let buildGoModule handle moving the binaries into `$out` and such.
