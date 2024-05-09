From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedate: init at 3.0
Date: Thu, 09 May 2024 21:40:18 +0000
Message-ID: <309885.rc1596014741@nixpkgs.nixlore.dev>
In-Reply-To: <309885.rc1595639190@nixpkgs.nixlore.dev>
References: <309885@nixpkgs.nixlore.dev> <309885.rc1595639190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309885#discussion_r1596014741
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filedate/default.nix b/pkgs/development/python-modules/filedate/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  fetchFromGitHub,
> +  pip,
> +  python-dateutil,
> +}:
> +buildPythonPackage rec {
> +  pname = "filedate";
> +  version = "3.0";
> +  format = "setuptools";

Updated. I also had to add `setuptools` to buildInputs or else I got the following error:
```
warning: Git tree '/home/thorny/Work/mine/nixpkgs/code' is dirty
error: builder for '/nix/store/cmaj76942mxlqk846w53nap8pg55dnyh-python3.11-filedate-3.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1126, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'setuptools'
       >
       > ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
       For full logs, run 'nix log /nix/store/cmaj76942mxlqk846w53nap8pg55dnyh-python3.11-filedate-3.0.drv'.

```
