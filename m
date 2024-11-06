From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Wed, 06 Nov 2024 10:22:26 +0000
Message-ID: <343156.rc1830745750@nixpkgs.nixlore.dev>
In-Reply-To: <343156.patch.10597023a8a7@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev> <343156.patch.10597023a8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#discussion_r1830745750
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rusq";
> +    repo = "slackdump";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-othSIR+KyekUt+/LWhaM5Y6LGsujDCZTfLJotTcPXc0=";
> +  };
> +
> +  nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.IOKitTools;

```suggestion
  nativeCheckInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.IOKitTools;
```

(courtesy of reno)
