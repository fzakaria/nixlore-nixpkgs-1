From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: 6.58 -> 7.21.01
Date: Tue, 16 Sep 2025 09:43:55 +0000
Message-ID: <369799.rc2351716652@nixpkgs.nixlore.dev>
In-Reply-To: <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
References: <369799@nixpkgs.nixlore.dev> <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369799#discussion_r2351716652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -41,35 +49,25 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  '';
> -
> -  checkPhase = ''
> -    runHook preCheck
> -    ${python3.interpreter} -m unittest discover --pattern "*_test.py" --buffer
> -    runHook postCheck
> -  '';
> +  pythonImportsCheck = [ "gam" ];

```suggestion

  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

```
passthru should always be just before meta
