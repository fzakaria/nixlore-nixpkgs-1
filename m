From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pgadmin4: fix build. Also fix flask-security-too
Date: Sat, 28 Oct 2023 11:55:45 +0000
Message-ID: <262702.rc1375241302@nixpkgs.nixlore.dev>
In-Reply-To: <262702.patch.b553f3a109ea@nixpkgs.nixlore.dev>
References: <262702@nixpkgs.nixlore.dev> <262702.patch.b553f3a109ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262702#discussion_r1375241302
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
> @@ -47,7 +48,7 @@
>  buildPythonPackage rec {
>    pname = "flask-security-too";
>    version = "5.3.0";
> -  format = "setuptools";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```

I'm surprised this doesn't require `setuptools` in `nativeBuildInputs`.
