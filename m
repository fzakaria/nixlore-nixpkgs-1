From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bugstalker: init at 0.1.4
Date: Fri, 26 Apr 2024 10:48:01 +0000
Message-ID: <306479.rc1580855452@nixpkgs.nixlore.dev>
In-Reply-To: <306479.patch.491dbda6153e@nixpkgs.nixlore.dev>
References: <306479@nixpkgs.nixlore.dev> <306479.patch.491dbda6153e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306479#discussion_r1580855452
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugstalker/package.nix b/pkgs/by-name/bu/bugstalker/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  cargoHash = "sha256-kp0GZ0cM57BMpH/8lhxevnBuJhUSH0rtxP4B/9fXYiU=";
> +
> +  buildInputs = [ libunwind ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  doCheck = false;

Please add a comment explaining why to disable tests.

If some tests can be enabled, use

```
  checkFlags = [
    # reason for disabling test
    "--skip=example::tests:example_test"
  ];
```
