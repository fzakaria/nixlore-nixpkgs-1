From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenmap: init at 7.95
Date: Thu, 01 May 2025 06:23:31 +0000
Message-ID: <393262.rc2069896222@nixpkgs.nixlore.dev>
In-Reply-To: <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
References: <393262@nixpkgs.nixlore.dev> <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393262#discussion_r2069896222
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "zenmap";
> +  version = nmap.version;
> +  pyproject = true;
> +
> +  src = nmap.src;
> +
> +  sourceRoot = "${nmap.name}/zenmap";

```suggestion
  prePatch = ''
    cd zenmap
  '';
```
`nmap.name` is not always nmap-7.95 (e.g. for cross or other configurations)
