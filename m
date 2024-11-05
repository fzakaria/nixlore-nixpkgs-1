From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: fix build with goolm, enable checks & version test
Date: Tue, 05 Nov 2024 12:38:45 +0000
Message-ID: <353730.rc1829282752@nixpkgs.nixlore.dev>
In-Reply-To: <353730.rc1829088015@nixpkgs.nixlore.dev>
References: <353730@nixpkgs.nixlore.dev> <353730.rc1829088015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353730#discussion_r1829282752
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -32,16 +35,30 @@ buildGoModule rec {
> [...]
> +      # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
> +      # see https://github.com/mautrix/signal/issues/401
> +      libsignal-ffi
> +    ];
> +
>    tags = lib.optional withGoolm "goolm";
>  
> +  CGO_LDFLAGS = [ "-lstdc++" ];

Yeah, right, makes sense. I'll see what I can come up with :+1:
