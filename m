From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 02 Oct 2024 15:50:04 +0000
Message-ID: <345652.rc1784814959@nixpkgs.nixlore.dev>
In-Reply-To: <345652.rc1784532397@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.rc1784532397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r1784814959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omada-sdn-controller/package.nix b/pkgs/by-name/om/omada-sdn-controller/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  gnugrep,
> +  gnused,
> +  dataDir ? "/var/lib/omada",
> +}:
> +
> +let
> +  # The 'arch' command is required during runtime with is equivalent to 'uname -m':
> +  arch = writeScriptBin "arch" "uname -m";

```suggestion
  arch = writeScriptBin "arch" "${lib.getExe' coreutils "uname"} -m";
```
