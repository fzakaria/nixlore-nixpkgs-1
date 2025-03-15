From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Sat, 15 Mar 2025 06:56:56 +0000
Message-ID: <303690.rc1996622884@nixpkgs.nixlore.dev>
In-Reply-To: <303690.rc1996337701@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.rc1996337701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996622884
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    owner = "atsb";
> +    repo = "Doom64EX-Plus";
> +    rev = "3fb15c40147f39573c676df35b6c92e6a0b82d77";
> +    hash = "sha256-me9rjCBNqQYFhmBsiuNko2RkVmqEs5RZoDUFshdWb6k=";
> +  };
> +
> +  nativeBuildInputs = [
> +    libGLU

Ah, it's included on darwin [here](https://github.com/atsb/Doom64EX-Plus/blob/3fb15c40147f39573c676df35b6c92e6a0b82d77/src/engine/gl_main.h#L33), that's why it builds successfully on Linux without it. I don't really see it used anywhere though (except [this comment](https://github.com/atsb/Doom64EX-Plus/blob/3fb15c40147f39573c676df35b6c92e6a0b82d77/src/engine/m_misc.c#L424)), so I highly suspect it's just an old code that should be removed; I don't have nix-darwin to test it though. Regardless, it should not be in `nativeBuildInputs` but in `buildInputs`, otherwise the darwin build will fail and the log you mentioned will reappear with `strictDeps`.
