From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 01:45:22 +0000
Message-ID: <301010.rc1554479651@nixpkgs.nixlore.dev>
In-Reply-To: <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554479651
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  projectFile = [ "smtp4dev.sln" ];
> +  nugetDeps = ./deps.nix;
> +
> +  executables = [ "Rnwood.Smtp4dev" ];
> +
> +  patchPhase = ''
> +    substituteInPlace Rnwood.Smtp4dev/Rnwood.Smtp4dev.csproj  --replace '$(SkipClientApp)' 'true'

This is probably alright but I have a solution that makes this a little simpler and closer to upstream, pretty much just these lines:

https://github.com/NixOS/nixpkgs/pull/301954/files#diff-07a157ea95483d0bac795e44c9288b6c62604c3385bf29426799e00ff953f65aR24-R35
```nix
  nativeBuildInputs = [
    nodejs
    nodejs.python
    npmHooks.npmConfigHook
    gcc
  ];

  npmRoot = "Rnwood.Smtp4dev/ClientApp";
  npmDeps = fetchNpmDeps {
    src = "${src}/${npmRoot}";
    hash = "sha256-VBcfRKYe/uPf6urWuLI5TrnX9bgiKiZKo+N4zL7O3SM=";
  };
```

With this, the build process works mostly entirely normally.
