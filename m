From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Sun, 26 Jan 2025 14:04:06 +0000
Message-ID: <373562.rc1929783530@nixpkgs.nixlore.dev>
In-Reply-To: <373562.rc1920990601@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.rc1920990601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1929783530
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    writers.writeNu "datadirs"
> +      # nu
> +      ''
> +        $env.XDG_DATA_DIRS
> +        | split row ":"
> +        | filter { $"($in)/gir-1.0" | path exists }
> +        | str join ":"
> +      '';

Hard to say what is the proper solution without knowing why does the program need access to GIR files at runtime. Typically, those are used at build time to generate bindings modules for static languages, and our `gobject-introspection` setup hook already populates `XDG_DATA_DIRS` at build time from dependencies:

https://github.com/NixOS/nixpkgs/blob/cf577e430899f96e0214a9d83f8f6905922611dd/pkgs/development/libraries/gobject-introspection/setup-hook.sh#L8-L10

As @PerchunPak says, this is not a problem with reproducibility thanks to the sandbox. The main issue would be that it might pick up GIR files pointing to typelibs for build platform when doing a cross-compilation but this software looks complex enough that cross-compilation will probably be broken in multiple different ways anyway so I would not worry about it. You can try `strictDeps = true` for peace of mind.

I also do not understand the reason for a custom environment variable rather than just using `XDG_DATA_DIRS` (following [XDG basedir spec](https://specifications.freedesktop.org/basedir-spec/latest/#variables)) + [`GI_GIR_PATH`](https://gitlab.gnome.org/GNOME/gobject-introspection/-/merge_requests/258).

We might want to [switch the setup hook to the latter](https://github.com/NixOS/nixpkgs/issues/32790) to make GIR paths easier to pick up.
