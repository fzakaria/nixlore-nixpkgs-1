From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: add QtWayland and certifi
Date: Mon, 15 Jan 2024 20:17:30 +0000
Message-ID: <281200.rc1452717878@nixpkgs.nixlore.dev>
In-Reply-To: <281200.patch.495b938c3b1c@nixpkgs.nixlore.dev>
References: <281200@nixpkgs.nixlore.dev> <281200.patch.495b938c3b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281200#discussion_r1452717878
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -53,6 +54,7 @@ python3.pkgs.buildPythonApplication {
>    '';
>  
>    nativeBuildInputs = lib.optionals enableQt [ wrapQtAppsHook ];
> +  buildInputs = [ ] ++ lib.optional stdenv.isLinux qtwayland;

```suggestion
  buildInputs = lib.optional stdenv.isLinux qtwayland;
```
