From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Mon, 16 Jun 2025 06:21:20 +0000
Message-ID: <417048.rc2149132822@nixpkgs.nixlore.dev>
In-Reply-To: <417048.patch.ee00dfdb2e51@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.patch.ee00dfdb2e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2149132822
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
> @@ -1,26 +1,187 @@
> [...]
> +  pango,
> +  cairo,
> +  pixman,
> +  libsecret,
> +  electron,
> +  xcbuild,
> +  buildPackages,
> +  callPackage,

I don't think there's any value in having 2 different packages that just return the same app built differently.

If we have a source-code-based packaging option, then we don't need the binary one at all, right?

Even in the case you want to keep it for some time as a fallback in case the new packaging has problems, I'd just add a new argument to the closure like this:

```suggestion
  callPackage,
  packagingMode ? "binary" if stdenv.hostPlatform.isDarwin else "source",
```

Then, inside this same folder, you can have a `package-from-source.nix` and a `package-from-bin.nix`.
