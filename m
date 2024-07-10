From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcurl: init at 2024.07.10
Date: Wed, 10 Jul 2024 22:49:18 +0000
Message-ID: <325779.rc1673141966@nixpkgs.nixlore.dev>
In-Reply-To: <325779.patch.206d68e865a6@nixpkgs.nixlore.dev>
References: <325779@nixpkgs.nixlore.dev> <325779.patch.206d68e865a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325779#discussion_r1673141966
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    install -D wcurl -t $out/bin
> +    wrapProgram $out/bin/wcurl --prefix PATH : ${lib.makeBinPath [ curl ]}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  '';
  
  passthru.updateScript = nix-update-script { };
  
  meta = with lib; {
```
