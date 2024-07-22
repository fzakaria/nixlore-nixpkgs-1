From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasbus: unstable-11-10-2022 -> 0-unstable-2023-07-10
Date: Mon, 22 Jul 2024 15:33:36 +0000
Message-ID: <328953.rc1686750918@nixpkgs.nixlore.dev>
In-Reply-To: <328953.patch.6dd77ec3dd04@nixpkgs.nixlore.dev>
References: <328953@nixpkgs.nixlore.dev> <328953.patch.6dd77ec3dd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328953#discussion_r1686750918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dasbus/default.nix b/pkgs/development/python-modules/dasbus/default.nix
> @@ -6,27 +6,33 @@
> [...]
>  
>    nativeBuildInputs = [ hatchling ];
>    propagatedBuildInputs = [ pygobject3 ];
>    nativeCheckInputs = [
>      dbus
> -    pytestCheckHook
> +    # causes build failure at pytestCheckPhase, FIXME: remove in future
> +    # pytestCheckHook

Set `doCheck = false` instead.
