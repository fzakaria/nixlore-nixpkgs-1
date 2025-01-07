From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Tue, 07 Jan 2025 20:01:53 +0000
Message-ID: <368138.rc1905978144@nixpkgs.nixlore.dev>
In-Reply-To: <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev> <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#discussion_r1905978144
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -1,34 +1,118 @@
> [...]
> +
> +  passthru.updateScript = lib.mkIf (app-type == "main") (
> +    writeShellScript "update-rquickshare.sh" ''
> +      ${lib.getExe nix-update} rquickshare
> +      sed -i 's/version = "0.0.0";/' pkgs/by-name/rq/rquickshare/package.nix
> +      ${lib.getExe nix-update} rquickshare-legacy
> +    ''
> +  );

Actually this will not work, my bad (`lib.mkIf` is only for the module system).

```suggestion
    if (app-type == "main") then
      (writeShellScript "update-rquickshare.sh" ''
        ${lib.getExe nix-update} rquickshare
        sed -i 's/version = "0.0.0";/' pkgs/by-name/rq/rquickshare/package.nix
        ${lib.getExe nix-update} rquickshare-legacy
      '')
    else
      null;
```
