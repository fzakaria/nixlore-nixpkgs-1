From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Sun, 16 Nov 2025 22:53:06 +0000
Message-ID: <392984.rc2532298163@nixpkgs.nixlore.dev>
In-Reply-To: <392984.rc2532272537@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev> <392984.rc2532272537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#discussion_r2532298163
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/de.capypara.FieldMonitor --prefix PATH ':' "$out/libexec"
> +  '';
> +
> +  nativeBuildInputs = [
> +    appstream
> +    appstream-glib

No, both are only used at build time.

No `appstream` and `appstream-glib` fails in `configurePhase`:
```
        > Program appstreamcli found: NO
        >
        > data/meson.build:53:15: ERROR: Program 'appstreamcli' not found or not executable
```

Pretty sure it was used to validate the appstream file, mainly for Flathub. Not super relevant for NixOS.

`libxml2` is used for operations on XML files during build (Glib tooling does some optimizations), but I noticed it wasn't needed; removing it still builds, but it then warns with `xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH`. I'd still rather keep it.
