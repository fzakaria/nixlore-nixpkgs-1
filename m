From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 18:37:52 +0000
Message-ID: <307880.rc1667406198@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667406198
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch b/pkgs/by-name/ld/ld64/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
> @@ -0,0 +1,311 @@
> [...]
> ++    }
> ++    const struct ccdigest_info* di = ccsha256_di();
> ++
> ++    ccdigest_di_decl(_di, ctx);
> ++    ccdigest_init(di, ctx);
> ++    ccdigest_update(di, ctx, count, bytes);
> ++    ccdigest_final(di, ctx, digest);
> ++}

so this looks like it is the shim and only sha256 is supported -- there is code in the patch to do sha1 that seems unused, can that be deleted and then this patch can just contain one file and can get rid of the calls to malloc and the static variables and simplify this to just be:

```c
void CCDigest(int type, const uint8_t* bytes, size_t count, uint8_t* digest) {
    if (type != kCCDigestSHA256) {
        fprintf(stderr, "no digest implemeted for type %d\n", type);
        exit(1);
    }
    const EVP_MD* provider = EVP_sha256();
    EVP_MD_CTX *ctx = EVP_MD_CTX_new();

    bool success = provider != NULL
        && ctx != NULL
        && EVP_MD_get_size(provider) == 32
        && EVP_DigestInit_ex2(ctx, provider, NULL)
        && EVP_DigestUpdate(ctx, bytes, count)
        && EVP_DigestFinal_ex(ctx, digest, NULL);

    EVP_MD_CTX_free(ctx);

    if (!success) {
        ERR_print_errors_fp(stderr);
        exit(1);
    }
}
```
