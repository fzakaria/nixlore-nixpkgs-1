From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Tue, 27 Feb 2024 15:59:37 +0000
Message-ID: <285264.rc1504513210@nixpkgs.nixlore.dev>
In-Reply-To: <285264.patch.9080c3655bf8@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev> <285264.patch.9080c3655bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#discussion_r1504513210
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -242,6 +253,19 @@ in lib.makeExtensible (self: ({
> [...]
> +    patches = [
> +      # Handle empty Git repositories / workdirs
> +      # required for /lib/tests/release.nix
> +      (fetchpatch {
> +        url = "https://github.com/NixOS/nix/commit/d2c6a93bd5a213e66c5e6774776889eecbe3e625.patch";
> +        hash = "sha256-lO6c7f1SzOKhKmYtU2Vaun1o7RvJvOBxKVgdamDAjQ8=";
> +      })
> +    ];

Hopefully this patch is short-lived.
