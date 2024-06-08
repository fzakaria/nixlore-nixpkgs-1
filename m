From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomboy-ng: init at 0.40
Date: Sat, 08 Jun 2024 22:16:33 +0000
Message-ID: <318263.rc1632120624@nixpkgs.nixlore.dev>
In-Reply-To: <318263.patch.187dff008976@nixpkgs.nixlore.dev>
References: <318263@nixpkgs.nixlore.dev> <318263.patch.187dff008976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318263#discussion_r1632120624
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    patches = [ ./simplify-build-script.patch ];
> +
> +    preBuild = "ln -s ../kcontrols kcontrols";
> +
> +    makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +    passthru.updateScript = nix-update-script { };

```suggestion
    passthru = {
      updateScript = nix-update-script { };
      kcontrols = fetchFromGitHub {
        owner = "davidbannon";
        repo = "KControls";
        rev = "4b74f50599544aa05d76385c21795ca9026e9657";
        hash = "sha256-AHpcbt5v9Y/YG9MZ/zCLLH1Pfryv0zH8UFCgY/RqrdQ=";
      };
    };
```
