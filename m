From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpig: init at 1.6
Date: Mon, 01 Apr 2024 08:40:10 +0000
Message-ID: <300555.rc1546118767@nixpkgs.nixlore.dev>
In-Reply-To: <300555.patch.7583ec12b017@nixpkgs.nixlore.dev>
References: <300555@nixpkgs.nixlore.dev> <300555.patch.7583ec12b017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300555#discussion_r1546118767
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dh/dhcpig/package.nix b/pkgs/by-name/dh/dhcpig/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "dhcpig";
> +  version = "1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "kamorin";
> +    repo = "DHCPig";
> +    rev = version;

Helps to avoid branch/tag confusion.

```suggestion
    rev = "refs/tags/${version}";
```
