From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nh: init at 3.4.12
Date: Tue, 05 Dec 2023 14:21:16 +0000
Message-ID: <272255.rc1415692766@nixpkgs.nixlore.dev>
In-Reply-To: <272255.patch.b62d471f62a2@nixpkgs.nixlore.dev>
References: <272255@nixpkgs.nixlore.dev> <272255.patch.b62d471f62a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272255#discussion_r1415692766
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    $out/bin/nh completions --shell fish > completions/nh.fish
> +
> +    installShellCompletion completions/*
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/nh \
> +      --prefix PATH : ${lib.makeBinPath propagatedBuildInputs} \

```suggestion
      --prefix PATH : ${lib.makeBinPath runtimeDeps} \
```
