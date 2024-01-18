From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fennel-ls: init at 0.1.0
Date: Thu, 18 Jan 2024 00:44:00 +0000
Message-ID: <281653.rc1456676898@nixpkgs.nixlore.dev>
In-Reply-To: <281653.r1828486917@nixpkgs.nixlore.dev>
References: <281653@nixpkgs.nixlore.dev> <281653.r1828486917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281653#discussion_r1456676898
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/fennel-ls/default.nix b/pkgs/development/tools/language-servers/fennel-ls/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "fennel language server";
> +    homepage = "https://git.sr.ht/~xerool/fennel-ls/";
> +    license = licenses.mit;
> +    platforms = platforms.all;

This seems to depend on where lua can run.

```suggestion
    platforms = lua.meta.platforms;
```
