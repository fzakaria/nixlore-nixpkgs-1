From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] haskellPackages: clean up overrides (part 2)
Date: Tue, 11 Feb 2025 20:51:13 +0000
Message-ID: <381264.rc1951583888@nixpkgs.nixlore.dev>
In-Reply-To: <381264.patch.33b132c6557a@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev> <381264.patch.33b132c6557a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264#discussion_r1951583888
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1992,8 +1992,7 @@ self: super: {
>    # https://github.com/obsidiansystems/database-id/issues/1
>    database-id-class = doJailbreak super.database-id-class;
>  
> -  # https://github.com/softwarefactory-project/matrix-client-haskell/issues/36
> -  # Restrictive bounds on aeson
> +  # 2025-02-11: Restrictive bounds on base64

These bounds weren't bogus apparently:

```
[3 of 7] Compiling Network.Matrix.Identity

src/Network/Matrix/Identity.hs:169:27: error: [GHC-83865]
    • Couldn't match type ‘base64-1.0:Data.Base64.Types.Internal.Base64
                             base64-1.0:Data.Base64.Types.Internal.UrlUnpadded
                             Data.Text.Internal.Lazy.Text’
                     with ‘Data.Text.Internal.Lazy.Text’
      Expected: Data.ByteString.Lazy.Internal.ByteString
                -> Data.Text.Internal.Lazy.LazyText
        Actual: Data.ByteString.Lazy.Internal.ByteString
                -> base64-1.0:Data.Base64.Types.Internal.Base64
                     base64-1.0:Data.Base64.Types.Internal.UrlUnpadded
                     Data.Text.Internal.Lazy.Text
    • In the first argument of ‘(.)’, namely ‘encodeBase64Unpadded’
      In the second argument of ‘(.)’, namely
        ‘encodeBase64Unpadded
           . bytestringDigest . sha256 . fromStrict . encodeUtf8’
      In the expression:
        toStrict
          . encodeBase64Unpadded
              . bytestringDigest . sha256 . fromStrict . encodeUtf8
    |
169 | encodeSHA256 = toStrict . encodeBase64Unpadded . bytestringDigest . sha256 . fromStrict . encodeUtf8
    |                           ^^^^^^^^^^^^^^^^^^^^
```

will need a patch.
