From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Sun, 01 Jun 2025 10:14:37 +0000
Message-ID: <409851.rc2118989858@nixpkgs.nixlore.dev>
In-Reply-To: <409851.rc2118821145@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev> <409851.rc2118821145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#discussion_r2118989858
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

:+1:, I understand all that prior to making my comment and have read through the plan and the matrix chat - and I'm generally in favour.

My review comment follows from my belief that ideally, the code and its comments should reflect "the present" -- how things are at the point it is merged. It is confusing if someone is trying to understand how nixpkgs is wired, and they find a comment like this, but it does not currently reflect reality.

I understand the work has to be staged, but I hold a concern that if the work gets interrupted after the merge of this, the commentary in the code remain wrong/incomplete/misleading potentially for a long time. So the commit which makes the statement in the comment true should be the one adding the comment. Before that time, the comment should try to reflect what is true 'in the present', if that can be clarified.
