From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Tue, 10 Sep 2024 11:22:29 +0000
Message-ID: <340054.rc1751765054@nixpkgs.nixlore.dev>
In-Reply-To: <340054.rc1749215903@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.rc1749215903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1751765054
X-GitHub-Login: SuperSandro2000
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

When cross compiling we cannot execute the binary to generate the files. Alternatives would be to use an emulator or compile the binary twice.
