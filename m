From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitrise: init at 2.19.0
Date: Sun, 11 Aug 2024 21:30:40 +0000
Message-ID: <332816.rc1713061873@nixpkgs.nixlore.dev>
In-Reply-To: <332816.rc1713010333@nixpkgs.nixlore.dev>
References: <332816@nixpkgs.nixlore.dev> <332816.rc1713010333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332816#discussion_r1713061873
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-X github.com/bitrise-io/bitrise/version.BuildNumber=0"
> +  ];
> +  CGO_ENABLED = 0;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/bitrise-io/bitrise/releases/tag/${src.rev}";

I'd recommend doing

```suggestion
    changelog = "https://github.com/bitrise-io/bitrise/releases";
```

as this will display the full changelog instead of the abbreviated version that only shows the changes for a specific release.
