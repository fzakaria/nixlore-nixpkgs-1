From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Mon, 08 Apr 2024 04:04:50 +0000
Message-ID: <288644.rc1555197866@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1555086566@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1555086566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1555197866
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    libedit
> +  ];
> +
> +  preConfigure = ''
> +    # Comment out zluda_blaslt in Cargo.toml
> +    sed -i '/zluda_blaslt/d' Cargo.toml
> +    # TODO: investigate test failure (the test seems to require build time env vars that aren't set on linux?)
> +    rm zluda_inject/tests/inject.rs

* For inject: `disable test written for windows only: https://github.com/vosen/ZLUDA/blob/774f4bcb37c39f876caf80ae0d39420fa4bc1c8b/zluda_inject/tests/inject.rs#L55`? (Though I see quite a few packages that just set `doCheck = false;` with no explanation or comments like `tests fail`.)
* For blaslt: Sorry, already forgot, you'll have to reinvestigate this @errnoh
