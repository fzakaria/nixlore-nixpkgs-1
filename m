From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.chewing (ibus-chewing): init at 2.1.4
Date: Mon, 02 Jun 2025 13:57:41 +0000
Message-ID: <407171.rc2121237312@nixpkgs.nixlore.dev>
In-Reply-To: <407171.patch.bfa36019b94e@nixpkgs.nixlore.dev>
References: <407171@nixpkgs.nixlore.dev> <407171.patch.bfa36019b94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407171#discussion_r2121237312
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    isIbusEngine = true;
> +    description = "The Chewing engine for IBus";
> +    homepage = "https://github.com/chewing/ibus-chewing";
> +    changelog = "https://github.com/chewing/ibus-chewing/blob/${finalAttrs.src.rev}/CHANGELOG.md";

`finalAttrs.src.rev` is more flexible, as it accommodates both `tag` and `rev` (used for `-unstable-` versions) passed to `fetchFromGitHub`.

PR #369506 ensures that `src.rev` be `"refs/tags/${tag}"` when the revision is specified by the `tag` argument of `fetchFromGitHub`.
