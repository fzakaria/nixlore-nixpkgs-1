From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmq: init at 1.4.4
Date: Mon, 07 Oct 2024 23:31:06 +0000
Message-ID: <346486.rc1791001183@nixpkgs.nixlore.dev>
In-Reply-To: <346486.patch.7985f2737e61@nixpkgs.nixlore.dev>
References: <346486@nixpkgs.nixlore.dev> <346486.patch.7985f2737e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346486#discussion_r1791001183
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgmq.nix b/pkgs/servers/sql/postgresql/ext/pgmq.nix
> @@ -0,0 +1,37 @@
> [...]
> +  dontConfigure = true;
> +
> +  buildInputs = [ postgresql ];
> +
> +  installPhase = ''
> +    install -D -t $out/share/postgresql/extension sql/*.sql
> +    install -D -t $out/share/postgresql/extension *.control
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -D -t $out/share/postgresql/extension sql/*.sql
    install -D -t $out/share/postgresql/extension *.control
    
    runHook postInstall
  '';
```
