From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: add darwin build
Date: Tue, 09 Apr 2024 20:36:22 +0000
Message-ID: <302812.rc1558257299@nixpkgs.nixlore.dev>
In-Reply-To: <302812.patch.8d029ac44193@nixpkgs.nixlore.dev>
References: <302812@nixpkgs.nixlore.dev> <302812.patch.8d029ac44193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302812#discussion_r1558257299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -33,6 +34,15 @@ let
>      hash = yarnHash;
>    };
>  
> +  # don't bother to test kerberos authentication
> +  # skip tests on macOS which fail due to an error in keyring, see https://github.com/NixOS/nixpkgs/issues/281214
> +  skippedTests = builtins.concatStringsSep "," ([
> +    "browser.tests.test_kerberos_with_mocking" ] ++ lib.optionals stdenv.isDarwin [

There should be a line break before ++
