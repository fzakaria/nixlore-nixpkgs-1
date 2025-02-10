From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: align rocq-core version on overrides
Date: Mon, 10 Feb 2025 12:40:21 +0000
Message-ID: <380871.rc1948986594@nixpkgs.nixlore.dev>
In-Reply-To: <380871.rc1948967126@nixpkgs.nixlore.dev>
References: <380871@nixpkgs.nixlore.dev> <380871.rc1948967126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380871#discussion_r1948986594
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -233,7 +234,8 @@ self = stdenv.mkDerivation {
>  }; in
>  if coqAtLeast "8.21" then self.overrideAttrs(o: {
>    # coq-core is now a shim for rocq
> -  propagatedBuildInputs = o.propagatedBuildInputs ++ [ rocq-core ];
> +  propagatedBuildInputs = o.propagatedBuildInputs
> +    ++ [ (rocq-core.override { version = o.exact-version; }) ];

OK, so I expect this code would work?
```suggestion
    ++ [ (rocq-core.override { inherit (args) version; }) ];
```

But fine with your solution as well.
