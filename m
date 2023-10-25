From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Wed, 25 Oct 2023 03:27:47 +0000
Message-ID: <263242.rc1371093947@nixpkgs.nixlore.dev>
In-Reply-To: <263242.patch.14ff056b465b@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.patch.14ff056b465b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1371093947
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    python3Packages.nuitka
> +  ];
> +
> +  buildInputs =
> +    [
> +      libadwaita
> +      libsoup_3
> +      glib-networking

```suggestion
      # needed for gstreamer https
      libsoup_3
      glib-networking
```

indicate that these are needed for https to work as removing them will not cause the build to break and is non-obvious why they are needed.
