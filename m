From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop.keytar: build against electron's node headers
Date: Tue, 25 Feb 2025 12:57:42 +0000
Message-ID: <384979.rc1969733133@nixpkgs.nixlore.dev>
In-Reply-To: <384979.patch.063e88549181@nixpkgs.nixlore.dev>
References: <384979@nixpkgs.nixlore.dev> <384979.patch.063e88549181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384979#discussion_r1969733133
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/keytar/default.nix b/pkgs/by-name/el/element-desktop/keytar/default.nix
> @@ -10,11 +10,27 @@
> [...]
> +  buildPackages,
> +  runCommand,
>  }:
>  
>  let
>    pinData = lib.importJSON ./pin.json;
>  
> +  # Make sure the native modules are built against electron's nodejs version

```suggestion
  # Make sure the native modules are built against electron's ABI
```
(or something similar)
the headers are not only different because they use a different nodejs internally, but e.g because they replace certain nodejs v8 headers with chromium v8 headers.
