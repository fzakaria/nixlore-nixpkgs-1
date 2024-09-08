From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Sun, 08 Sep 2024 12:32:08 +0000
Message-ID: <340054.rc1749215903@nixpkgs.nixlore.dev>
In-Reply-To: <340054.patch.aec399ee4b4e@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.patch.aec399ee4b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1749215903
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
> @@ -7,41 +7,30 @@
> [...]
>    ldflags = ["-s" "-w" "-X github.com/juanfont/headscale/cmd/headscale/cli.Version=v${version}"];
>  
>    nativeBuildInputs = [installShellFiles];
>    checkFlags = ["-short"];
>  
> -  tags = ["ts2019"];
> -
>    postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
