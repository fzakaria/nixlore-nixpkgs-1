From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: init at 3.51.1
Date: Sat, 20 Apr 2024 11:53:02 +0000
Message-ID: <305308.rc1573260326@nixpkgs.nixlore.dev>
In-Reply-To: <305308.patch.3e72972a25dc@nixpkgs.nixlore.dev>
References: <305308@nixpkgs.nixlore.dev> <305308.patch.3e72972a25dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305308#discussion_r1573260326
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : "${libPath}"
> +    )
> +  '';
> +
> +  # FIXME: Should I replace these with a git-patch?
> +  postPatch = ''
> +    substituteInPlace src/lms/main.cpp --replace '"/etc/lms.conf"' '"${placeholder "out"}/share/lms/lms.conf"'

```suggestion
    substituteInPlace src/lms/main.cpp --replace '"/etc/lms.conf"' "$out/share/lms/lms.conf"
```
