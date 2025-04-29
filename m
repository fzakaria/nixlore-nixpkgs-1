From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 12:46:34 +0000
Message-ID: <397658.rc2066255697@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.65d159f75c82@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.65d159f75c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066255697
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpclib/package.nix b/pkgs/by-name/rp/rpclib/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "RPC library for C++, providing both a client and server implementation";
> +    homepage = "https://github.com/rpclib/rpclib/";
> +    license = with lib.licenses; [ mit ];

This will probably not change too often to justify opening a `with *;`. So I'd suggest:

```suggestion
    license = lib.licenses.mit;
```
