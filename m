From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: 0.1.4 -> 0.1.5
Date: Sat, 21 Oct 2023 14:55:09 +0000
Message-ID: <262500.rc1367741913@nixpkgs.nixlore.dev>
In-Reply-To: <262500.patch.e2bedf4ece1d@nixpkgs.nixlore.dev>
References: <262500@nixpkgs.nixlore.dev> <262500.patch.e2bedf4ece1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262500#discussion_r1367741913
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/yazi/default.nix b/pkgs/applications/file-managers/yazi/default.nix
> @@ -60,6 +61,10 @@ rustPlatform.buildRustPackage rec {
>      ''
>        wrapProgram $out/bin/yazi \
>           --prefix PATH : "${makeBinPath runtimePaths}"
> +      installShellCompletion --cmd ${pname} \

```suggestion
      installShellCompletion --cmd yazi \
```
same result but less misleading / more flexible code
