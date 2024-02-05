From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Mon, 05 Feb 2024 22:43:06 +0000
Message-ID: <286368.rc1479016525@nixpkgs.nixlore.dev>
In-Reply-To: <286368.patch.f0962ef6a559@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev> <286368.patch.f0962ef6a559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#discussion_r1479016525
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gerbonara/default.nix b/pkgs/development/python-modules/gerbonara/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "gerbonara";
> +  version = "v1.2.0";
> +  src = fetchFromGitHub {
> +    owner = "jaseg";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-VU4Of90YUPoLuiUpIDwSUfxQOoKChNbZE0klHkHEmaY=";

```suggestion
  version = "1.2.0";

  src = fetchFromGitHub {
    owner = "jaseg";
    repo = "gerbonara";
    rev = "v${version}";
    hash = "sha256-VU4Of90YUPoLuiUpIDwSUfxQOoKChNbZE0klHkHEmaY=";
```
