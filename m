From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Mon, 07 Jul 2025 15:39:44 +0000
Message-ID: <402198.rc2190430170@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2190330914@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2190330914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2190430170
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
> @@ -12,7 +12,8 @@ let
>  in
>  runCommand "zig-cc-${zig.version}"
>    {
> -    pname = "zig-cc";
> +    # Use clang so that meta.mainProgram is set right.
> +    pname = "${targetPrefix}clang";

Because `zig cc` uses libclang with some extra stuff.
