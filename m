From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.guestfs: 1.40.1 -> 1.40.2; mark broken on 3.13
Date: Wed, 14 May 2025 06:38:19 +0000
Message-ID: <406620.rc2088162138@nixpkgs.nixlore.dev>
In-Reply-To: <406620.patch.8f60e7ea6f0a@nixpkgs.nixlore.dev>
References: <406620@nixpkgs.nixlore.dev> <406620.patch.8f60e7ea6f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406620#discussion_r2088162138
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
> @@ -8,12 +9,12 @@
>  
>  buildPythonPackage rec {
>    pname = "guestfs";
> -  version = "1.40.1";
> +  version = "1.40.2";
>    format = "setuptools";

```suggestion
  # Fixed in 1.42, but no tarball available
  # https://bugzilla.redhat.com/show_bug.cgi?id=2343777
  disabled = pythonAtLeast "3.13";
```
And remove meta.broken
