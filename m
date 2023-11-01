From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Wed, 01 Nov 2023 00:01:37 +0000
Message-ID: <264410.rc1378269759@nixpkgs.nixlore.dev>
In-Reply-To: <264410.patch.f8e7a64bfb8b@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev> <264410.patch.f8e7a64bfb8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#discussion_r1378269759
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix b/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  passthru.driverPath = "/lib/libfprint-2/tod-1";
> +
> +  meta = with lib; {
> +    description = "Elan(04f3:0c4b) driver module for libfprint-2-tod Touch OEM Driver";
> +    homepage = "https://support.lenovo.com/us/en/downloads/ds560939-elan-fingerprint-driver-for-ubuntu-2204-thinkpad-e14-gen-4-e15-gen-4";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

According to the documentation, you'll have to add yourself as maintainer (or someone else if you find someone willing to maintain the package).

- https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package (far down from this subheader)
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

You'll also have to add yourself in a separate commit to `lib/maintainers.nix`. You can see some good examples of how this should be done among the [merged first contribution PRs](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Amerged+label%3A%228.has%3A+package+%28new%29%22+label%3A%2212.+first-time+contribution%22+)

```suggestion
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    maintainers = with maintainers; [ qdlmcfresh ];
```
