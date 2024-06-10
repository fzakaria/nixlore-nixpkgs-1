From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Mon, 10 Jun 2024 08:22:23 +0000
Message-ID: <315409.rc1632809306@nixpkgs.nixlore.dev>
In-Reply-To: <315409.rc1632326660@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.rc1632326660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1632809306
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ossia-score";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ossia";
> +    repo = "score";
> +    rev = "fd8efedb29be05ce3b7ea067fdfdcae6537ebb47";

Yes, like shown in the link, you can do something like this:

```nix
  patches = [
    # A nice comment explaining why this is needed
    (fetchpatch {
      name = "fix-missing-libsamplerate.patch";
      url = "https://github.com/ossia/libossia/commit/23f64e41473905d4b5c8c0267140dc60412253ee.patch";
      hash = ""; # to be filled
    })

    # Another comment
    (fetchpatch {
      # ...
    })
  ];
```

You will need to add `fetchpatch` in the arguments at the top.
