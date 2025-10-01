From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionbalance: init at 0.2.4
Date: Wed, 01 Oct 2025 07:25:50 +0000
Message-ID: <418363.rc2393690391@nixpkgs.nixlore.dev>
In-Reply-To: <418363.patch.4e11ddec246d@nixpkgs.nixlore.dev>
References: <418363@nixpkgs.nixlore.dev> <418363.patch.4e11ddec246d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418363#discussion_r2393690391
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitLab {
> +    domain = "gitlab.torproject.org";
> +    owner = "tpo";
> +    repo = "onion-services/onionbalance";
> +    rev = version;
> +    hash = "sha256-amwKP9LJ7aHPECNUNTluFpgIFSRLxR7eHQxBxW5574I=";
> +  };
> +  propagatedBuildInputs = with python313Packages; [

```suggestion
  build-system = [
    setuptools
  ];

  dependencies = with python313Packages; [
```
This is the new schema for Python packages. Also setuptools is only required at build time.
