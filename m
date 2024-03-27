From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinymist: init at 0.11.1
Date: Wed, 27 Mar 2024 22:14:44 +0000
Message-ID: <298972.rc1542105477@nixpkgs.nixlore.dev>
In-Reply-To: <298972.patch.6200b145063f@nixpkgs.nixlore.dev>
References: <298972@nixpkgs.nixlore.dev> <298972.patch.6200b145063f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298972#discussion_r1542105477
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymist/package.nix b/pkgs/by-name/ti/tinymist/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [
> +    libgit2
> +    openssl
> +    zlib
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.CoreServices
> +    darwin.apple_sdk.frameworks.Security

It has to be the newer version of the SDK or darwin x86 will fail. (see the [build failure](https://logs.ofborg.org/?key=nixos/nixpkgs.298972&attempt_id=f098cb00-cbea-4200-805c-765b064e658f))
```suggestion
    darwin.apple_sdk_11_0.frameworks.CoreFoundation
    darwin.apple_sdk_11_0.frameworks.CoreServices
    darwin.apple_sdk_11_0.frameworks.Security
```
