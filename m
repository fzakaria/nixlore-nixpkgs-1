From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Fri, 03 Apr 2026 18:47:20 +0000
Message-ID: <390356.rc3033948987@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3033948987
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    maintainers = with lib.maintainers; [ reputable2772 ];
> +    platforms = [
> +      # No aarch64-linux, since upstream does not officially support it.
> +      "x86_64-linux"
> +      # Disable darwin due to daemon networking errors
> +      # "x86_64-darwin"
> +      # "aarch64-darwin"
> +    ];

```suggestion
    platforms = lib.platforms.unix;
    badPlatforms = lib.platforms.darwin; # Disable darwin due to daemon networking errors
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
```

Does the source repo contain binary native codes? Does Gradle pull in binary native codes? If not, then it is probably able to support any platform that can run JRE and GL. You can test building it on aarch64-linux on GitHub Actions. If yes, then you should also add `binaryNativeCode` to `meta.sourceProvenance`. The `binaryBytecode` should be there either way because Gradle pulls compiled Java classes. 

It is still okay to leave it as it is now, though. We can leave further support to future contributors.
