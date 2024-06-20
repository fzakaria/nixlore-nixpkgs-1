From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unstoppableswap: init at 0.6.3
Date: Thu, 20 Jun 2024 11:55:54 +0000
Message-ID: <296637.rc1647457442@nixpkgs.nixlore.dev>
In-Reply-To: <296637.patch.dcbb1a00b352@nixpkgs.nixlore.dev>
References: <296637@nixpkgs.nixlore.dev> <296637.patch.dcbb1a00b352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296637#discussion_r1647457442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unstoppableswap/package.nix b/pkgs/by-name/un/unstoppableswap/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    categories = [ "Utility" ];
> +    startupWMClass = "UnstoppableSwap";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/UnstoppableSwap \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/UnstoppableSwap \
```
