From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinymist: init at 0.11.1
Date: Thu, 28 Mar 2024 01:29:04 +0000
Message-ID: <298972.rc1542205833@nixpkgs.nixlore.dev>
In-Reply-To: <298972.patch.6200b145063f@nixpkgs.nixlore.dev>
References: <298972@nixpkgs.nixlore.dev> <298972.patch.6200b145063f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298972#discussion_r1542205833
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
> +    darwin.apple_sdk_11_0.frameworks.CoreFoundation
> +    darwin.apple_sdk_11_0.frameworks.CoreServices
> +    darwin.apple_sdk_11_0.frameworks.Security

I don't know why this wasn't required to build on my system, but still seems to be needed for x86 build according to ofborg.
```suggestion
    darwin.apple_sdk_11_0.frameworks.Security
    darwin.apple_sdk_11_0.frameworks.SystemConfiguration
```
