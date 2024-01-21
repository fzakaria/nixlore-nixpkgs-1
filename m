From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Sun, 21 Jan 2024 19:47:55 +0000
Message-ID: <282401.rc1461085892@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.0474c0aff4d9@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.0474c0aff4d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1461085892
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -14,6 +14,25 @@ let
> [...]
> +          "x86_64-darwin" = pkgsLocal.gnu64;
> +          "aarch64-darwin" = pkgsLocal.aarch64-multiplatform;
> +        };
> +
> +        supportedHosts = lib.concatStringsSep ", " (lib.attrNames hostToGuest);
> +
> +        message =
> +          "Unsupported non-Linux host system: ${hostPlatform.system}, supported: ${supportedHosts}";

```suggestion
          "NixOS Test: don't know which VM guest system to pair with VM host system: ${hostPlatform.system}. Perhaps you intended to run the tests on a Linux host, or one of the following systems that may run NixOS tests: ${supportedHosts}";
```
