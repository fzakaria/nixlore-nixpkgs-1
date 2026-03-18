From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldit: init at 52
Date: Wed, 18 Mar 2026 14:33:48 +0000
Message-ID: <390321.rc2953870876@nixpkgs.nixlore.dev>
In-Reply-To: <390321.rc2908571418@nixpkgs.nixlore.dev>
References: <390321@nixpkgs.nixlore.dev> <390321.rc2908571418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390321#discussion_r2953870876
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldit/package.nix b/pkgs/by-name/fo/foldit/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "Foldit";
> +  };
> +
> +  stdenv = stdenvNoCC;
> +
> +  hotUpdates = (lib.importJSON ./hot-updates.json).${stdenv.hostPlatform.system} or { };

It should not throw an error if I just evaluate `foldit.meta.platforms`. Currently the result is expected.
