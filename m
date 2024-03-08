From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyp: 1.1.0 -> 1.2.0
Date: Fri, 08 Mar 2024 14:56:31 +0000
Message-ID: <292693.rc1517824734@nixpkgs.nixlore.dev>
In-Reply-To: <292693.rc1517078798@nixpkgs.nixlore.dev>
References: <292693@nixpkgs.nixlore.dev> <292693.rc1517078798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292693#discussion_r1517824734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyp/default.nix b/pkgs/development/python-modules/pyp/default.nix
> @@ -1,56 +1,68 @@
> [...]
> +
> +    nativeCheckInputs = [
> +      pytestCheckHook
> +      bc
> +      jq
> +    ];
> +
> +    propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [

We don't support such old python anyway, so we could just drop it
