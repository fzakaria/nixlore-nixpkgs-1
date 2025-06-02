From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Mon, 02 Jun 2025 10:44:02 +0000
Message-ID: <409851.rc2120759990@nixpkgs.nixlore.dev>
In-Reply-To: <409851.rc2118821145@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev> <409851.rc2118821145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#discussion_r2120759990
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8227,6 +8227,43 @@ with pkgs;
> [...]
> +      pkgs.zig.cc or fallback
> +    else if useLLVM then
> +      pkgs.llvmPackages.clang or fallback
> +    else
> +      # NOTE: we shouldn't imply GCC, ideally we should either fallback, null, or error.
> +      pkgs.gcc or fallback;
> +
> +  # The C compiler to use

I suggest either removing the comments (I don't think they're adding much as it is?) or elaborate them so that they precisely reflect the intent of the behaviour as it is currently on the master branch once this lands.

You could even include a reference to the design doc so that the intended development trajectory is clear - that would also lead to it being discoverable by those reading the sources, leading to increased collaboration/support/testing on the project.
