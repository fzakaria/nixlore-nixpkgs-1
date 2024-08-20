From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: use NIX_SSL_CERT_FILE as a fallback
Date: Tue, 20 Aug 2024 15:11:04 +0000
Message-ID: <335294.c2299102172@nixpkgs.nixlore.dev>
In-Reply-To: <335294@nixpkgs.nixlore.dev>
References: <335294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335294#issuecomment-2299102172
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some research on this environment variable.

It's mentioned in `src/libstore/globals.hh` with the documentation for [ssl-cert-file](https://nix.dev/manual/nix/2.24/command-ref/conf-file.html#conf-ssl-cert-file).

The only code that reads it is in `src/libstore/globals.cc`, in the `Settings::Settings` constructor:

```
    auto sslOverride = getEnv("NIX_SSL_CERT_FILE").value_or(getEnv("SSL_CERT_FILE").value_or(""));
    if (sslOverride != "")
        caFile = sslOverride;
```

So `settings.caFile` is the variable that gets influenced. That gets read in these functions:

1. `src/libstore/unix/build/local-derivation-goal.cc`, in the `LocalDerivationGoal::runChild` function. This use occurs in a large `#if __linux__` block, and is only relevant to Linux. It's inside of `if (!derivationType->isSandboxed())` -- which the comment indicates is for fixed-output derivations -- and if set, maps `/etc/ssl/certs/ca-certificates.crt` to the canonical path of `caFile`.

2. `src/libstore/s3-binary-cache-store.cc`, in the `S3Helper::makeConfig` function. This in turn is called from the `S3Helper::S3Helper` constructor, which passes it through to the `S3Client` constructor, which is part of [aws-sdk-cpp](https://github.com/aws/aws-sdk-cpp). This eventually makes it way to `src/aws-cpp-sdk-core/source/http/crt/CRTHttpClient.cpp` and `src/aws-cpp-sdk-core/source/http/curl/CurlHttpClient.cpp` which influences the certificate for the HTTP proxy (if configured) or the call itself.

3. `src/libstore/filetransfer.cc`, in the `curlFileTransfer::init` method. It's only read if `request.verifyTLS` is true, and is passed through `curl_easy_setopt(req, CURLOPT_CAINFO, settings.caFile.get().c_str());`
