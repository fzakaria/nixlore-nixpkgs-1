From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 14:38:14 +0000
Message-ID: <383645.rc1963687560@nixpkgs.nixlore.dev>
In-Reply-To: <383645.patch.a4c87a38533a@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev> <383645.patch.a4c87a38533a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#discussion_r1963687560
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty-unwrapped/package.nix b/pkgs/by-name/gh/ghostty-unwrapped/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  passthru = {

```suggestion
  passthru = {
    inherit appRuntime;
```
This will help us know if we need the above GTK app hook
