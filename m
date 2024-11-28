From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 06:09:23 +0000
Message-ID: <359718.rc1861554785@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.a6f79bc60b27@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.a6f79bc60b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1861554785
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai-tools/default.nix b/pkgs/development/python-modules/crewai-tools/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  beautifulsoup4,
> +  selenium,
> +  docx2txt,
> +  docker,
> +  embedchain,
> +}:
> +
> +let

The `let...in` clause is not needed here, I would recommend using `rec` here, and the rest of the files too.
I usually do not advocate for using it, and `buildPythonPackage` doesn't support `finalAttrs` yet.
