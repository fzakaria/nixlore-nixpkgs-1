From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lima-bin: drop; alias to lima
Date: Wed, 14 May 2025 15:48:39 +0000
Message-ID: <406910.rc2089255802@nixpkgs.nixlore.dev>
In-Reply-To: <406910.patch.d3e1f04cce1f@nixpkgs.nixlore.dev>
References: <406910@nixpkgs.nixlore.dev> <406910.patch.d3e1f04cce1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406910#discussion_r2089255802
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1010,6 +1010,7 @@ mapAliases {
>    licensor = throw "'licensor' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
>    lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
>    lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
> +  lima-bin = lima; # Added 2025-05-13

Maybe we could show a message to let users know that it has been replaced by `lima`, rather than replacing it silently?
```suggestion
  lima-bin = lib.warnOnInstantiate "lima-bin has been replaced by lima" lima; # Added 2025-05-13
```

```console
> nix build .#lima-bin
evaluation warning: lima-bin has been replaced by lima
```
