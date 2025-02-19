From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stig: fix evaluation dropping check dependency `python3Packages.asynctest`
Date: Wed, 19 Feb 2025 21:00:42 +0000
Message-ID: <383465.rc1962367001@nixpkgs.nixlore.dev>
In-Reply-To: <383465.patch.14fc7a902080@nixpkgs.nixlore.dev>
References: <383465@nixpkgs.nixlore.dev> <383465.patch.14fc7a902080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383465#discussion_r1962367001
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stig/package.nix b/pkgs/by-name/st/stig/package.nix
> @@ -19,7 +19,7 @@ python310Packages.buildPythonApplication rec {
>      sha256 = "sha256-lSFI4/DxWl17KFgLXZ7c5nW/e5IUGN7s8Gm6wTM5ZWg=";
>    };
>  
> -  propagatedBuildInputs = with python310Packages; [
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
