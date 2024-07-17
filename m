From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friction-graphics: init at 1.0.0-rc.3
Date: Wed, 17 Jul 2024 21:12:31 +0000
Message-ID: <322957.rc1681757039@nixpkgs.nixlore.dev>
In-Reply-To: <322957.patch.786876dc1e45@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev> <322957.patch.786876dc1e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957#discussion_r1681757039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  version = "0.9.6";
> +  src = fetchgit {
> +    url = "https://github.com/friction2d/friction";
> +    rev = version;
> +    sha256 = "sha256-QjwkijsTAEEN1VqGtIfsNsHTM1DIRUp+hfABuXoj+nU=";
> +    fetchSubmodules = true;
> +  };
> +  buildInputs = [

```suggestion
  version = "0.9.6";

  src = fetchgit {
    url = "https://github.com/friction2d/friction";
    rev = version;
    sha256 = "sha256-QjwkijsTAEEN1VqGtIfsNsHTM1DIRUp+hfABuXoj+nU=";
    fetchSubmodules = true;
  };

  buildInputs = [
```

Please use fetchFromGitHub instead. If possible that uses an archive download which is faster and more reproducible.
