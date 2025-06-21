From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-desktop-viewer: 0.1.4 -> 0.2.2
Date: Sat, 21 Jun 2025 00:54:48 +0000
Message-ID: <418195.rc2159798315@nixpkgs.nixlore.dev>
In-Reply-To: <418195.patch.a4e1c973d76f@nixpkgs.nixlore.dev>
References: <418195@nixpkgs.nixlore.dev> <418195.patch.a4e1c973d76f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418195#discussion_r2159798315
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
> @@ -3,48 +3,48 @@
> [...]
>    ldflags = [
>      "-s"
>      "-w"
> +    "-X main.version=${finalAttrs.version}"
>    ];
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_12;
> +  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk;

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk ];
```

non-blocking: I really cannot point to where in the styleguide this is and it seems nowhere; I just have been told this a few times.
