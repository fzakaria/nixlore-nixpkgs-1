From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tailscale: 1.82.5 -> 1.84.0
Date: Fri, 23 May 2025 02:45:06 +0000
Message-ID: <409723.rc2103692585@nixpkgs.nixlore.dev>
In-Reply-To: <409723.patch.69984d594fc4@nixpkgs.nixlore.dev>
References: <409723@nixpkgs.nixlore.dev> <409723.patch.69984d594fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409723#discussion_r2103692585
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -98,6 +98,10 @@ buildGoModule {
>  
>      # several tests hang
>      rm tsnet/tsnet_test.go
> +
> +    # new test, probably missing import
> +    # reported: https://github.com/tailscale/tailscale/issues/16051
> +    rm tsnet/packet_filter_test.go

tsnet_test.go has [scope for `tsnet`, not for `tsnet_test`](https://github.com/tailscale/tailscale/blob/980ab4244dd7eab399fcda8f258621b324b5924d/tsnet/tsnet_test.go#L4), so it's required by other tsnet tests.

```suggestion
    # several tests hang, but keeping the file for tsnet/packet_filter_test.go
    substituteInPlace tsnet/tsnet_test.go \
      --replace-fail 'func Test' 'func skippedTest'
```

Replacing this locally suppresses the `undefined: startControl` error on my x86_64-linux.
However, even after this change, I eventually need to ignore the tests defined in packet_filter_test.go itself. This is achieved by adding the following to skippedTests:

```diff
+          # context deadline exceeded
+          "TestPacketFilterFromNetmap"
```

I still think this approach is better than removing the entire file. This is because upstream may add other relevant tests to packet_filter_test.go in the future, and we should retain its structure to easily adapt to those changes.
