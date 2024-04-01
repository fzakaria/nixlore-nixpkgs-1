From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Mon, 01 Apr 2024 23:23:40 +0000
Message-ID: <298042.rc1546958088@nixpkgs.nixlore.dev>
In-Reply-To: <298042.patch.321f34088522@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.patch.321f34088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1546958088
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
> @@ -0,0 +1,218 @@
> [...]
> +      Brave browser blocks the ads and trackers that slow you down,
> +      chew up your bandwidth, and invade your privacy. Brave lets you
> +      contribute to your favorite creators automatically.
> +    '';
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.mpl20;
> +    maintainers = with lib.maintainers; [ uskudnik rht jefflabonte nasirhm buckley310 ];
> +    platforms = [ platform ];

```suggestion
    platforms = [ "aarch64-linux" "x86_64-linux" ];
```

You're seeing an `8.has: clean-up` label instead of `8.has: package (new)`. That's because `brave` doesn't appear to be buildable on an x86_64-linux machine, where `meta.platforms` evaluates to `[ "x86_64-linux" ]`.
