From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisper-cpp: 1.7.2 -> 1.7.5
Date: Tue, 18 Feb 2025 22:30:11 +0000
Message-ID: <382394.rc1960682313@nixpkgs.nixlore.dev>
In-Reply-To: <382394.patch.20b19da25782@nixpkgs.nixlore.dev>
References: <382394@nixpkgs.nixlore.dev> <382394.patch.20b19da25782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382394#discussion_r1960682313
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
> @@ -126,6 +123,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>        (cmakeBool "GGML_NATIVE" false)
>        (cmakeBool "BUILD_SHARED_LIBS" (!effectiveStdenv.hostPlatform.isStatic))
>      ]
> +    ++ optional effectiveStdenv.hostPlatform.isDarwin (cmakeBool "WHISPER_BUILD_EXAMPLES" true)

```suggestion
    ++ [ (cmakeBool "WHISPER_BUILD_EXAMPLES" effectiveStdenv.hostPlatform.isDarwin) ]
```
