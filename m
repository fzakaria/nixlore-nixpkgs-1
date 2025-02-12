From: "lzszt" <lzszt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Wed, 12 Feb 2025 19:14:27 +0000
Message-ID: <368427.rc1953260750@nixpkgs.nixlore.dev>
In-Reply-To: <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1953260750
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +  preBuild = ''
> +    rm -r Grayjay.ClientServer/wwwroot/web
> +    cp -r ${frontend} Grayjay.ClientServer/wwwroot/web
> +  '';
> +
> +  postInstall = ''
> +    chmod +x $out/lib/grayjay/cef/dotcefnative

```suggestion
    chmod +x $out/lib/grayjay/cef/dotcefnative
    chmod +x $out/lib/grayjay/ffmpeg
```
