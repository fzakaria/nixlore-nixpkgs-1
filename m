From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woke: init at 0.19.0
Date: Wed, 05 Mar 2025 04:30:46 +0000
Message-ID: <386750.rc1980671170@nixpkgs.nixlore.dev>
In-Reply-To: <386750.patch.aea362944d07@nixpkgs.nixlore.dev>
References: <386750@nixpkgs.nixlore.dev> <386750.patch.aea362944d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386750#discussion_r1980671170
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woke/package.nix b/pkgs/by-name/wo/woke/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/get-woke/woke/cmd.Version=${version}"
> +    "-X=github.com/get-woke/woke/cmd.Commit=${src.tag}"
> +    "-X=github.com/get-woke/woke/cmd.Date=1970-01-01T00:00:00Z"
> +  ];
> +

```suggestion
  nativeCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgram = "${placeholder "out"}/bin/woke";
  versionCheckProgramArg = [ "--version" ];
```
