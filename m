From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sat, 23 Nov 2024 14:06:05 +0000
Message-ID: <358316.rc1855200184@nixpkgs.nixlore.dev>
In-Reply-To: <358316.patch.e0431c7d4f74@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.patch.e0431c7d4f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1855200184
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcount/package.nix b/pkgs/by-name/tc/tcount/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Count your code by tokens and patterns in the syntax tree. A tokei/scc/cloc alternative";
> +    homepage = "https://github.com/rrethy/tcount";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;

https://github.com/RRethy/tcount/blob/341d9aa29512257bf7dfd7e843d02fdcfd583387/README.md?plain=1#L43

>Mac or Linux

They describes only supports Linux + MacOS
So excluding other Unix family might be stable?

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```

https://github.com/NixOS/nixpkgs/blob/960c72853a13924b2f966345ceb5c0951c4f0d55/lib/systems/doubles.nix#L111
https://github.com/NixOS/nixpkgs/blob/8f77bbf229564cdad33748822219e0fb1474e144/lib/systems/inspect.nix#L94
