From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glider: init at 0.16.3
Date: Fri, 19 Apr 2024 16:27:26 +0000
Message-ID: <295219.rc1572632380@nixpkgs.nixlore.dev>
In-Reply-To: <295219.patch.e0a91b293b73@nixpkgs.nixlore.dev>
References: <295219@nixpkgs.nixlore.dev> <295219.patch.e0a91b293b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295219#discussion_r1572632380
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glider/package.nix b/pkgs/by-name/gl/glider/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  postInstall = ''
> +    substituteInPlace systemd/glider@.service \
> +      --replace "/usr/bin/glider" "$out/bin/glider"

```suggestion
      --replace-fail "/usr/bin/glider" "$out/bin/glider"
```
