From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.baize: fix build
Date: Sat, 15 Mar 2025 14:28:05 +0000
Message-ID: <390036.rc1996879113@nixpkgs.nixlore.dev>
In-Reply-To: <390036.patch.5bc0d4dc82d4@nixpkgs.nixlore.dev>
References: <390036@nixpkgs.nixlore.dev> <390036.patch.5bc0d4dc82d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390036#discussion_r1996879113
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/baize/default.nix b/pkgs/development/python-modules/baize/default.nix
> @@ -22,6 +23,13 @@ buildPythonPackage rec {
>      hash = "sha256-vsYt1q8QEDmEXjd8dlzHr85Fz3YAjPowS+oBWYGbG1o=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
  patches = [
    # Fix tests failing with httpx>=0.28
    # https://github.com/abersheeran/baize/pull/74
    (fetchpatch {
```
