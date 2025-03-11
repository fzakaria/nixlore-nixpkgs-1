From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.simplekv: fix dependencies
Date: Tue, 11 Mar 2025 12:37:02 +0000
Message-ID: <388796.rc1989163554@nixpkgs.nixlore.dev>
In-Reply-To: <388796.rc1988801614@nixpkgs.nixlore.dev>
References: <388796@nixpkgs.nixlore.dev> <388796.rc1988801614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388796#discussion_r1989163554
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplekv/default.nix b/pkgs/development/python-modules/simplekv/default.nix
> @@ -1,4 +1,9 @@
>  {
> +  azure-storage-blob,
> +  boto3,
> +  google-cloud-storage,
> +  pymongo,
> +  redis,

I'll just put this here :)
```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pythonOlder,
  setuptools,

  # optional dependencies
  azure-storage-blob,
  boto3,
  dulwich,
  google-cloud-storage,
  pymongo,
  redis,

  # testing
  mock,
  pytestCheckHook,
  six,
}:
```

As previously stated, it's a nonblocking nit, so ofc I would also accept your PR if you find this idea to be silly ^^
