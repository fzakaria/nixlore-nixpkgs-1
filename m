From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] home-assistant: 2025.4.1 -> 2025.4.2
Date: Sat, 12 Apr 2025 19:39:37 +0000
Message-ID: <398160.rc2040727674@nixpkgs.nixlore.dev>
In-Reply-To: <398160.patch.4887beb00370@nixpkgs.nixlore.dev>
References: <398160@nixpkgs.nixlore.dev> <398160.patch.4887beb00370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398160#discussion_r2040727674
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gcal-sync/default.nix b/pkgs/development/python-modules/gcal-sync/default.nix
> @@ -27,6 +28,15 @@ buildPythonPackage rec {
>      hash = "sha256-8VUXW6tIX43TV7UIxeforZIxAUqGY9uqpz6WGyH4d8E=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {

```suggestion
    (fetchpatch {
```
is preferred because it doesn't have problems with stable commit hashes.
