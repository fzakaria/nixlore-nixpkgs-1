From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.10.7 -> 0.11.5; stalwart-mail.webadmin: 0.1.20 -> 0.1.24
Date: Tue, 28 Jan 2025 17:41:55 +0000
Message-ID: <377252.rc1932608307@nixpkgs.nixlore.dev>
In-Reply-To: <377252.patch.36e8d9eb9628@nixpkgs.nixlore.dev>
References: <377252@nixpkgs.nixlore.dev> <377252.patch.36e8d9eb9628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377252#discussion_r1932608307
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
> @@ -3,25 +3,33 @@
> [...]
> +  '';
>  
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    versionCheckProgramArg = [ "--version" ];
>  
> -  meta = {
> +  meta = stalwart-mail.meta // {

`talwart-mail.meta` gets appended with extra info by `stdenv.mkDerivation`, so doing `//` might result in unexpected behaviour.

What I recommend is just doing `inherit (stalwart-mail.meta) homepage changelog license;`
Being explicit with `meta` is less error-prone.
