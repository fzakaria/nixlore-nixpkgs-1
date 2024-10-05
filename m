From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin: install shell completions
Date: Sat, 05 Oct 2024 13:03:15 +0000
Message-ID: <346587.rc1788590620@nixpkgs.nixlore.dev>
In-Reply-To: <346587.patch.41bc2b274025@nixpkgs.nixlore.dev>
References: <346587@nixpkgs.nixlore.dev> <346587.patch.41bc2b274025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346587#discussion_r1788590620
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubelogin/default.nix b/pkgs/applications/networking/cluster/kubelogin/default.nix
> @@ -18,6 +18,17 @@ buildGoModule rec {
>      "-X main.goVersion=${lib.getVersion go}"
>    ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
