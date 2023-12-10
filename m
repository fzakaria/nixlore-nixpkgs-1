From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Sun, 10 Dec 2023 10:54:33 +0000
Message-ID: <272353.rc1421727684@nixpkgs.nixlore.dev>
In-Reply-To: <272353.patch.3e6ae42d56b6@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev> <272353.patch.3e6ae42d56b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#discussion_r1421727684
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -1,82 +1,82 @@
> [...]
> -    (if stdenv.hostPlatform.isDarwin then JavaScriptCore else duktape)
> +    curl
> +  ] ++ lib.optionals enableDuktape [
> +    duktape
>    ] ++ (if stdenv.hostPlatform.isDarwin then [
> -    SystemConfiguration
>      CoreFoundation
> +    JavaScriptCore

It does not look like JavaScriptCore is supported anymore?

https://github.com/libproxy/libproxy/blob/42b58efd268bc0726dd4ec4e6a37d6ebb5e09cb5/docs/architecture.md#L29-L31

We should probably make duktape unconditional.
