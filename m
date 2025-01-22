From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Wed, 22 Jan 2025 22:31:03 +0000
Message-ID: <294622.rc1926063925@nixpkgs.nixlore.dev>
In-Reply-To: <294622.rc1923866270@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.rc1923866270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1926063925
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "XEphem";
> +    repo = "XEphem";
> +    rev = version;
> +    hash = "sha256-TuzXrWoJOAHg31DrJObPcHBXgtqR/KWKFRsqddPzL4c=";
> +  };
> +
> +  sourceRoot = "${src.name}/GUI/xephem";

`sourceRoot` is not a formal parameter. It is set as environment variable and used in `pkgs/stdenv/generic/setup.sh` (line 1300+).

Probably the problem is that the mode bit of parent directories is not changed to allow writing, when using sourceRoot.
