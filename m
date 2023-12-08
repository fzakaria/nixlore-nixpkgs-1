From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pint: init at 0.51.0
Date: Fri, 08 Dec 2023 21:05:18 +0000
Message-ID: <272939.rc1421026043@nixpkgs.nixlore.dev>
In-Reply-To: <272939.patch.3b9470078c77@nixpkgs.nixlore.dev>
References: <272939@nixpkgs.nixlore.dev> <272939.patch.3b9470078c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272939#discussion_r1421026043
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  subPackages = [ "cmd/pint" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.version=${version}"
> +    "-X=main.commit=${src.rev}"
> +  ];

```suggestion

  CGO_ENABLED = 0;
  
  ldflags = [
    "-s"
    "-w"
    "-buildid="
    "-X=main.version=${version}"
    "-X=main.commit=${src.rev}"
  ];
```
