From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Sun, 11 Aug 2024 20:12:23 +0000
Message-ID: <332592.rc1713050620@nixpkgs.nixlore.dev>
In-Reply-To: <332592.rc1704708642@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev> <332592.rc1704708642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#discussion_r1713050620
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  cargoHash = "sha256-vrzcNdLY2PkyZ1eLwOiONRHVAolbTDxytEgi09WkDZQ=";
> +
> +  nativeCheckInputs = [ git ];
> +  preCheck = ''
> +    patchShebangs tests/editor/fake_editor.sh
> +  '';
> +
> +  nativeBuildInputs = [ installShellFiles ];

it works, thanks !

i see `result/bin/git-gamble` but i don't see `result/bin/git`

Without this direct symbolic link, is it possible for the garbage collector to delete `git` if the user doesn't depend on it directly ?
