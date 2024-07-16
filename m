From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: unstable-2020-06-12 -> 3.35-unstable-2024-06-13, fix tests, move to by-name
Date: Tue, 16 Jul 2024 15:13:50 +0000
Message-ID: <327430.rc1679599223@nixpkgs.nixlore.dev>
In-Reply-To: <327430.rc1678211566@nixpkgs.nixlore.dev>
References: <327430@nixpkgs.nixlore.dev> <327430.rc1678211566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327430#discussion_r1679599223
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  extraLibs ? [ ],
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  # i3pystatus moved to rolling release:
> +  # https://github.com/enkore/i3pystatus/issues/584
> +  version = "3.35-unstable-2024-06-13";
> +  pname = "i3pystatus";

Yes, `checkInputs` is similar to `buildInputs` (e.g.: runtime dependencies), while `nativeCheckInputs` is similar to `nativeBuildInputs` (e.g.: build dependencies).
