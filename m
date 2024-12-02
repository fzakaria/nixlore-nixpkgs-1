From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenoh: initial add 1.0.3
Date: Mon, 02 Dec 2024 20:08:29 +0000
Message-ID: <361087.rc1866544239@nixpkgs.nixlore.dev>
In-Reply-To: <361087.patch.9486e836ccf7@nixpkgs.nixlore.dev>
References: <361087@nixpkgs.nixlore.dev> <361087.patch.9486e836ccf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361087#discussion_r1866544239
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh/package.nix b/pkgs/by-name/ze/zenoh/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      "--skip openclose_udp_only_connect_with_interface_restriction"
> +      # thread 'openclose_udp_only_connect_with_interface_restriction' panicked at io/zenoh-transport/tests/unicast_openclose.rs:802:63:
> +      # index out of bounds: the len is 0 but the index is 0
> +      "--skip openclose_udp_only_listen_with_interface_restriction"
> +    ];
> +
> +    passthru.tests.version = testers.testVersion {
> +      package = self;

Looking at how other packages do this: I think you can avoid of the `let ... in self` construction and just put `zenoh` into the input parameter list and write:
```suggestion
      package = zenoh;
```

(see here for example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/weggli/package.nix)
