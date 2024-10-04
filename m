From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maputnik: init at 2.1.1
Date: Fri, 04 Oct 2024 07:47:50 +0000
Message-ID: <340160.rc1787305486@nixpkgs.nixlore.dev>
In-Reply-To: <340160.patch.0ca6d9a6f4bb@nixpkgs.nixlore.dev>
References: <340160@nixpkgs.nixlore.dev> <340160.patch.0ca6d9a6f4bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340160#discussion_r1787305486
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maputnik/package.nix b/pkgs/by-name/ma/maputnik/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    const DesktopVersion = "1.1.1"
> +    const EditorVersion = "${version}"
> +  '';
> +
> +  preConfigure = ''
> +    cp ${versionGo} version.go
> +    cp -r ${maputnikNpm}/lib/editor .

```suggestion
    cp "$versionGo" version.go
    cp -r "$maputnikNpm"/lib/editor .
```

This makes them overridable
