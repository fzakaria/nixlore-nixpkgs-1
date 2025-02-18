From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: init at 3.0.41
Date: Tue, 18 Feb 2025 17:42:41 +0000
Message-ID: <368948.rc1960218116@nixpkgs.nixlore.dev>
In-Reply-To: <368948.patch.fb5b073ea014@nixpkgs.nixlore.dev>
References: <368948@nixpkgs.nixlore.dev> <368948.patch.fb5b073ea014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368948#discussion_r1960218116
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    icon = "filen-desktop";
> +    exec = "filen-desktop %u";
> +    categories = [ "Office" ];
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +in
> +appimageTools.wrapType2 rec {

```suggestion
appimageTools.wrapType2 {
```

When using `let in`, there is no need to use `rec`.
