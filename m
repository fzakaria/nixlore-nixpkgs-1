From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] `devShellTools`: add environment functions
Date: Thu, 18 Jul 2024 23:26:43 +0000
Message-ID: <324789.rc1683600415@nixpkgs.nixlore.dev>
In-Reply-To: <324789.patch.b5389e2ae9ce@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev> <324789.patch.b5389e2ae9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789#discussion_r1683600415
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dev-shell-tools/tests/default.nix b/pkgs/build-support/dev-shell-tools/tests/default.nix
> @@ -42,4 +64,112 @@ in
> [...]
> +          if [[ "$2" != "$3" ]]; then
> +            echo "expected: $3"
> +            echo "actual: $2"
> +            exit 1
> +          fi
> +        }
> +        ${
> +          concatStringsSep "\n"

Should we use `lib.concatLines` here? IIRC the only difference is the trailing newline.
