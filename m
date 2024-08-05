From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Mon, 05 Aug 2024 23:07:54 +0000
Message-ID: <332592.rc1704708642@nixpkgs.nixlore.dev>
In-Reply-To: <332592.patch.59cd5ef4eca2@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev> <332592.patch.59cd5ef4eca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#discussion_r1704708642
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

at runtime, `git-gamble` needs to have `git` in the `$PATH`

i tryied to add `buildInputs = [ git ];`

but that don't make `git` available in the `$PATH` when installing `git-gamble`, i didn't see the difference, so i removed the line
