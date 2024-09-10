From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Tue, 10 Sep 2024 21:30:06 +0000
Message-ID: <341095.rc1752748260@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.0c8d623c530b@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.0c8d623c530b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1752748260
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readline/6.3.nix b/pkgs/development/libraries/readline/6.3.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  strictDeps = true;
> +  propagatedBuildInputs = [ ncurses ];
> +
> +  patchFlags = [ "-p0" ];
> +
> +  configureFlags =
> +    lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)

```suggestion
    lib.optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
```
