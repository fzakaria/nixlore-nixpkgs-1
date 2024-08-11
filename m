From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Sun, 11 Aug 2024 16:35:00 +0000
Message-ID: <332592.rc1713019974@nixpkgs.nixlore.dev>
In-Reply-To: <332592.rc1704708642@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev> <332592.rc1704708642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#discussion_r1713019974
X-GitHub-Login: afh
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

Would wrapping `git-gamble` in `postInstall` make `git` available to `git-gamble` at runtime, @pinage404 ?

```nix
    wrapProgram git-gamble \
      --prefix PATH : "${lib.makeBinPath [ git ]}"
```
