From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Tue, 12 Nov 2024 12:42:32 +0000
Message-ID: <350177.rc1838037836@nixpkgs.nixlore.dev>
In-Reply-To: <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1838037836
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +      cp --recursive * "$out"
> +    ''
> +    + (lib.strings.concatStringsSep "\n" (
> +      map (docFile: ''
> +        cp "${docFile}" "$out/share/doc/${docFile.name}"
> +      '') docFiles
> +    ))
> +    + ''

I wonder if nixfmt would handle this better if interpolation was used instead of concatenation?

Also, this is a good place to use [`concatMapStringsSep`](https://noogle.dev/f/lib/strings/concatMapStringsSep) :grin: 

```nix
installPhase = ''
  # ...

  ${
    lib.strings.concatMapStringsSep "\n" (file: ''
      cp "${file}" "$out/share/doc/${file.name}"
    '') docFiles
  }

  # ...
'';

```

(Purely stylistic, so feel free to ignore)
