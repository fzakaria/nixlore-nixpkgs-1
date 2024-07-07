From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-cpp: init
Date: Sun, 07 Jul 2024 14:10:58 +0000
Message-ID: <324905.rc1667702604@nixpkgs.nixlore.dev>
In-Reply-To: <324905.rc1667701354@nixpkgs.nixlore.dev>
References: <324905@nixpkgs.nixlore.dev> <324905.rc1667701354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324905#discussion_r1667702604
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hello-cpp/package.nix b/pkgs/by-name/he/hello-cpp/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  ninja,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "hello-cpp";
> +  src = ./src;
> +  nativeBuildInputs = [ cmake ninja ];

Proposal, thoughts?
```nix
  meta = {
    description = "A basic sanity check that C++ and cmake infrastructure is working";
    platforms = lib.platforms.all;
    maintainers = stdenv.cc.meta.maintainers or [];
    mainProgram = "hello-cpp";
  };
```

This choice puts it on the cc wrapper maintainers and would reflect the choice of stdenv: `pkgsLLVM.hello-cpp` etc.
