From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Thu, 21 Nov 2024 19:17:29 +0000
Message-ID: <356622.rc1852716563@nixpkgs.nixlore.dev>
In-Reply-To: <356622.rc1852629187@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.rc1852629187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1852716563
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -1,28 +1,114 @@
> [...]
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    wrapProgramShell $out/share/pyfa/pyfa \
> +      ''${gappsWrapperArgs[@]} \
> +
> +    runHook postFixup
> +  '';

not sure if this change is correct, already attempted it before and it does render the following error
```
(pyfa:33501): GLib-GIO-ERROR **: 14:14:11.871: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  ./bin/pyfa
```
and break the application.

while using the fixupPhase strategy does solve problem.
maybe something else in the preFixup result would solve the problem?
