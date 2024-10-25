From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Fri, 25 Oct 2024 06:13:15 +0000
Message-ID: <349470.rc1816056950@nixpkgs.nixlore.dev>
In-Reply-To: <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1816056950
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +        jcommand
> +        makeWrapper
> +      ];
> +
> +      mitmCache = gradle.fetchDeps {
> +        pkg = apkeditor;
> +        data = ./deps-apkeditor.json;
> +      };

Why do we need to build the deps separately? Can apkeditor's gradle script not fetch those deps on its own?
