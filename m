From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fofax: init at 0.1.47
Date: Sun, 15 Dec 2024 18:15:55 +0000
Message-ID: <335799.rc1885793924@nixpkgs.nixlore.dev>
In-Reply-To: <335799.patch.b40d0751728d@nixpkgs.nixlore.dev>
References: <335799@nixpkgs.nixlore.dev> <335799.patch.b40d0751728d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335799#discussion_r1885793924
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fofax/package.nix b/pkgs/by-name/fo/fofax/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  modRoot = "cmd/fofax";
> +
> +  meta = {
> +    description = "Command line query tool based on fofa.info API";
> +    homepage = "https://github.com/xiecat/fofax";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ hakutaku ];
> +    mainProgram = "fofax";

```suggestion
    mainProgram = "fofax";
    broken = stdenv.hostPlatform.isDarwin;
```
> link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg

(just checked the Darwin build attempt)
