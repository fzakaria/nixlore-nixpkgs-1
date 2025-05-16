From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] try: 0.2.0 -> 0.2.0-unstable-2025-02-25
Date: Fri, 16 May 2025 10:13:52 +0000
Message-ID: <407566.rc2092768881@nixpkgs.nixlore.dev>
In-Reply-To: <407566.rc2092694881@nixpkgs.nixlore.dev>
References: <407566@nixpkgs.nixlore.dev> <407566.rc2092694881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407566#discussion_r2092768881
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
> @@ -1,37 +1,68 @@
> [...]
> +        attr
>        ]
>      }
>      runHook postInstall
>    '';
> +  postInstall = "installManPage man/try.1.gz";
> +  doInstallCheck = true;
> +  installCheckPhase = "$out/bin/try -v";

Done, I set the env var version to 0.2.0 since it's the version that try will print.
