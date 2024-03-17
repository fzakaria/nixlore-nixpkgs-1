From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbfc-linux: init at 0.1.15
Date: Sun, 17 Mar 2024 14:32:35 +0000
Message-ID: <296199.rc1527525552@nixpkgs.nixlore.dev>
In-Reply-To: <296199.patch.ba10aacec83e@nixpkgs.nixlore.dev>
References: <296199@nixpkgs.nixlore.dev> <296199.patch.ba10aacec83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296199#discussion_r1527525552
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  installPhase = ''
> +    make ${builtins.concatStringsSep " " installFlags}\
> +         install-core \
> +         install-configs\
> +         install-docs\
> +         install-completion
> +  '';

```suggestion
  installFlags = ["PREFIX=$(out)" "confdir=$(out)/etc"];
  installTargets = ["install-core" "install-configs" "install-docs" "install-completion"];
```
