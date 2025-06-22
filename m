From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: init at 1.2.0
Date: Sun, 22 Jun 2025 08:37:20 +0000
Message-ID: <414976.rc2160265747@nixpkgs.nixlore.dev>
In-Reply-To: <414976.rc2160264357@nixpkgs.nixlore.dev>
References: <414976@nixpkgs.nixlore.dev> <414976.rc2160264357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414976#discussion_r2160265747
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  preBuild = ''
> +    substituteInPlace src/app/layout.tsx --replace-fail \
> +      "{ Figtree, Inter } from \"next/font/google\"" \
> +      "localFont from \"next/font/local\""
> +
> +    substituteInPlace src/app/layout.tsx --replace-fail \
> +      "Inter({ subsets: [\"latin\"] })" \
> +      "localFont({ src: './Inter.ttf' })"

fixed :)
