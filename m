From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Wed, 25 Oct 2023 03:23:34 +0000
Message-ID: <263242.rc1371091629@nixpkgs.nixlore.dev>
In-Reply-To: <263242.patch.14ff056b465b@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.patch.14ff056b465b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1371091629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  preFixup = ''
> +     gappsWrapperArgs+=(
> +    --prefix PYTHONPATH : "$PYTHONPATH"
> +    --prefix LD_LIBRARY_PATH : "${libsoup_3.out}/lib"
> +    --prefix PATH : "${lib.makeBinPath [yt-dlp]}"
> +     )

```suggestion
     buildPythonPath "$pythonPath"
     gappsWrapperArgs+=(
    --prefix PYTHONPATH : "$program_PYTHONPATH"
    --prefix PATH : "$program_PATH"
    # needed for gstreamer https
    --prefix LD_LIBRARY_PATH : "${libsoup_3.out}/lib"
     )
```

i think using "$PYTHONPATH" is frowned upon as it adds unnecessary dependencies. buildPythonPath seems slightly better.
