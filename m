From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Sun, 08 Jun 2025 04:57:43 +0000
Message-ID: <409075.rc2134411507@nixpkgs.nixlore.dev>
In-Reply-To: <409075@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2134411507
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edit/package.nix b/pkgs/by-name/mi/microsoft-edit/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      unfamiliar with terminals can easily use.
> +    '';
> +    mainProgram = "edit";
> +    homepage = "https://github.com/microsoft/edit";
> +    changelog = "https://github.com/microsoft/edit/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ RossSmyth ];
> +  };

Is `meta.platforms` missing? I assume this package doesn't support Darwin, since you're using `patchelf`.

BTW, I’m not very familiar with Rust, but I’ve noticed that many Rust packages also omit the `meta.platforms` field (a search for `rustPlatform.buildRustPackage` yields over [2,000 results](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+rustPlatform.buildRustPackage&type=code), but only [828 files](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+rustPlatform.buildRustPackage+platforms&type=code) include the platforms attribute. I'm not sure if this is intentional or simply an oversight.
