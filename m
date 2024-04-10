From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules/gem-config: Add fix for commonmarker
Date: Wed, 10 Apr 2024 08:27:23 +0000
Message-ID: <302960.rc1559055516@nixpkgs.nixlore.dev>
In-Reply-To: <302960.patch.b8baa4a5e88b@nixpkgs.nixlore.dev>
References: <302960@nixpkgs.nixlore.dev> <302960.patch.b8baa4a5e88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302960#discussion_r1559055516
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -121,6 +121,14 @@ in
>      dependencies = [ "cocoapods" ];
>    };
>  
> +  commonmarker = attrs: {
> +    nativeBuildInputs = [ rustup libiconv ];
> +    preInstall = ''
> +      export HOME=$TMPDIR # this line removes a bug where value of $HOME is set to a non-writable /homeless-shelter dir

```suggestion
      # use a temporarily writable HOME
      export HOME=$TMPDIR
```
