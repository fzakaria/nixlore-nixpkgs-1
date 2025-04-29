From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] holo-daemon: init at 0.7.0, holo-cli: init at 0.5.0
Date: Tue, 29 Apr 2025 10:35:23 +0000
Message-ID: <402789.rc2066024058@nixpkgs.nixlore.dev>
In-Reply-To: <402789.r2802907254@nixpkgs.nixlore.dev>
References: <402789@nixpkgs.nixlore.dev> <402789.r2802907254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402789#discussion_r2066024058
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holod/package.nix b/pkgs/by-name/ho/holod/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "`holo` daemon that provides the routing protocols, tools and policies";
> +    homepage = "https://github.com/holo-routing/holo";
> +    teams = with lib.teams; [ ngi ];
> +    maintainers = with lib.maintainers; [ themadbit ];
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
    mainProgram = "holod";
```
By the looks of the Cargo.toml, `holod` is the only executable there: https://github.com/holo-routing/holo/blob/76923e23ca7f6d814bdada38276cd4797a5f604d/holo-daemon/Cargo.toml#L56-L58
