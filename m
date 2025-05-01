From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.benchopt: init at 1.6.0
Date: Thu, 01 May 2025 08:58:06 +0000
Message-ID: <401838.c2844410949@nixpkgs.nixlore.dev>
In-Reply-To: <401838@nixpkgs.nixlore.dev>
References: <401838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401838#issuecomment-2844410949
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu May 1, 2025 at 8:28 AM CEST, Pol Dellaiera wrote:
> @drupol commented on this pull request.
>
>
>
>> @@ -51,11 +51,16 @@ buildPythonPackage rec {
>      export HOME=$TMPDIR
>    '';
>
> -  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
> -    # fail due to sandbox environment
> -    "CacheStamp.expired"
> -    "userhome"
> -  ];
> +  disabledTests =
> +    [
> +      # fails on python 3.13, see https://github.com/Erotemic/ubelt/issues/157
> +      "import_module_from_name"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # fail due to sandbox environment
> +      "CacheStamp.expired"
> +      "userhome"
>
> Perhaps this test would work by using writableaTmpDirAsHomeHook ?

Yes, it seems to work, thanks!

>> @@ -0,0 +1,94 @@
> +{
> +  buildPythonPackage,
> +  fetchPypi,
> +  lib,
> +  pytestCheckHook,
>
> Please move this in its own category , it should not be there, usually it is at the end of the list.

Done!
