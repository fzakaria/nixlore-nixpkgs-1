From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.7.6 -> 2.8.4
Date: Sun, 02 Jun 2024 20:12:20 +0000
Message-ID: <316076.rc1623645510@nixpkgs.nixlore.dev>
In-Reply-To: <316076.patch.ba913eda2df8@nixpkgs.nixlore.dev>
References: <316076@nixpkgs.nixlore.dev> <316076.patch.ba913eda2df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316076#discussion_r1623645510
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -57,7 +57,7 @@ buildGoModule {
>        --fish <($out/bin/caddy completion fish) \
>        --zsh <($out/bin/caddy completion zsh)
>    '';
> -
> +  tags = [ "nobadger" ];

Is there a particular reason why you added `tags` all the way down at line 60, between `postInstall` and `passthru.tests` instead of somewhere at the top, best probably right below `ldflags` but before `nativeBuildInputs`?

If there isn't a reason, please move it up.

It's really confusing and easy to overlook otherwise.

If you feel fancy, you can add a comment why `nobadger` is needed:


```suggestion
  # matches upstream
  tags = [ "nobadger" ];
```
