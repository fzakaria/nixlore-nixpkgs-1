From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Sun, 19 May 2024 14:51:35 +0000
Message-ID: <312900.rc1606047882@nixpkgs.nixlore.dev>
In-Reply-To: <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1606047882
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/IMSProg_database_update \
> +      --suffix PATH : "${lib.makeBinPath [ gnome.zenity wget ]}"
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    changelog = "https://github.com/bigbigmdm/IMSProg/releases/tag/v${version}";
```
