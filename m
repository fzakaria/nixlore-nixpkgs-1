From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mitmproxy: init
Date: Fri, 04 Jul 2025 08:37:26 +0000
Message-ID: <421815.rc2184742457@nixpkgs.nixlore.dev>
In-Reply-To: <421815.patch.bdd3e4f38ac1@nixpkgs.nixlore.dev>
References: <421815@nixpkgs.nixlore.dev> <421815.patch.bdd3e4f38ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421815#discussion_r2184742457
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mitmproxy.nix b/nixos/tests/mitmproxy.nix
> @@ -0,0 +1,129 @@
> [...]
> +    let
> +      addonScript = pkgs.writeText "addon-script" ''
> +        def request(flow):
> +            flow.request.path = "/new"
> +      '';
> +    in
> +    ''
> +      def curl(command: str, proxy: bool):

How about we make proxy an optional argument?

```suggestion
      def curl(command: str, proxy: bool = False):
```

This would make the code more readable:

```py
      t.assertEqual("0", curl("http://localhost:8000/counter"))
```

```py
      curl("-X POST http://localhost:8000/counter", proxy=True)
```
