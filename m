From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Sun, 08 Jun 2025 15:05:25 +0000
Message-ID: <409075.rc2134731578@nixpkgs.nixlore.dev>
In-Reply-To: <409075.rc2134411507@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev> <409075.rc2134411507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2134731578
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edit/package.nix b/pkgs/by-name/mi/microsoft-edit/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      unfamiliar with terminals can easily use.
> +    '';
> +    mainProgram = "edit";
> +    homepage = "https://github.com/microsoft/edit";
> +    changelog = "https://github.com/microsoft/edit/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ RossSmyth ];
> +  };

I was able to successfully build on `aarch64-darwin` after removing `patchelf`:

```patch
- postFixup = ''
+ postFixup = stdenv.hostPlatform.isLinux ''
```

Most functionality works, but Ctrl-F is currently broken since upstream isn’t fully ready. I noticed that the [upstream hardcodes `load_library(c"libicuuc.so")`](https://github.com/microsoft/edit/blob/5c5471e9443353b0f60c5380e515c4559e0316b1/src/sys/unix.rs#L462-L468), but on Darwin it should be loading a `.dylib` instead. (microsoft/edit#443)

I’d prefer to just leave a comment there and wait for someone who needs the functionality to come along and address it.
