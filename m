From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Sun, 27 Oct 2024 10:09:47 +0000
Message-ID: <351392.rc1818029717@nixpkgs.nixlore.dev>
In-Reply-To: <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1818029717
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    ];
> +
> +  # Tests need a display to run
> +  doCheck = false;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +

```suggestion
  versionCheckProgramArg = "--version";

```

`versionCheckHook` tries `--help` first:
> Did not find version 0.3.0 in the output of the command /nix/store/2ycs0rsgmpz5lpy7ishcdxx945rf5wc7-packetry-0.3.0/bin/packetry --help

Lets reduce build time a tiny bit by calling with the correct argument directly ;)
