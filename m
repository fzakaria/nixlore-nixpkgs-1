From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyditz: fix build
Date: Mon, 28 Oct 2024 07:43:34 +0000
Message-ID: <351822.rc1818511110@nixpkgs.nixlore.dev>
In-Reply-To: <351822.patch.ce50474f660b@nixpkgs.nixlore.dev>
References: <351822@nixpkgs.nixlore.dev> <351822.patch.ce50474f660b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351822#discussion_r1818511110
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyditz/package.nix b/pkgs/by-name/py/pyditz/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-2gNlrpBk4wxKJ1JvsNeoAv2lyGUc2mmQ0Xvn7eiaJVE=";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [ setuptools-scm ];
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
