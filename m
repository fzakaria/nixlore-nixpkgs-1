From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlc: adopt
Date: Sun, 20 Oct 2024 20:50:45 +0000
Message-ID: <349728.rc1807940637@nixpkgs.nixlore.dev>
In-Reply-To: <349728.rc1807472882@nixpkgs.nixlore.dev>
References: <349728@nixpkgs.nixlore.dev> <349728.rc1807472882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349728#discussion_r1807940637
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlc/package.nix b/pkgs/by-name/sq/sqlc/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --zsh <($out/bin/sqlc completion zsh)
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = sqlc;
> +    command = "sqlc version";
> +    version = "v${version}";
> +  };

Actually that preference for `versionCheckHook` might become outdated soon:
https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1807896827

So keep `testers.testVersion` or both ;)
