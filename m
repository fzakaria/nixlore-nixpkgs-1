From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: accept posthog 4
Date: Thu, 15 May 2025 20:06:58 +0000
Message-ID: <407112.rc2091884819@nixpkgs.nixlore.dev>
In-Reply-To: <407112.patch.6174410ae7a3@nixpkgs.nixlore.dev>
References: <407112@nixpkgs.nixlore.dev> <407112.patch.6174410ae7a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407112#discussion_r2091884819
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
> @@ -19,15 +19,16 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      "textual"
>    ];
>  
> -  nativeBuildInputs = with python3.pkgs; [
> +  nativeBuildInputs = with python3Packages; [
>      makeWrapper
>      poetry-core
>    ];

```suggestion
  nativeBuildInputs = [
    makeWrapper
  ];

  build-system = with python3Packages; [
    poetry-core
  ];
```
