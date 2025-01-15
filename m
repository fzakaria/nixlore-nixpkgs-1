From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: init at 3.14.0
Date: Wed, 15 Jan 2025 17:17:24 +0000
Message-ID: <319150.rc1917058695@nixpkgs.nixlore.dev>
In-Reply-To: <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
References: <319150@nixpkgs.nixlore.dev> <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319150#discussion_r1917058695
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyscraper/package.nix b/pkgs/by-name/sk/skyscraper/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion --cmd Skyscraper \
> +      --bash supplementary/bash-completion/Skyscraper.bash
> +  '';
> +
> +  preFixup = ''
> +    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ p7zip ]})

```suggestion
    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ p7zip ]})
    patchShebangs $out/bin/*.py
```
Seems it didn't do this automatically.
