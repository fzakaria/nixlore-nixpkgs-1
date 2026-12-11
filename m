From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.2.4 -> 4.3.1
Date: Fri, 11 Dec 2026 16:27:50 +0000
Message-ID: <600769.rc4890610638@nixpkgs.nixlore.dev>
In-Reply-To: <600769.rc4888829997@nixpkgs.nixlore.dev>
References: <600769@nixpkgs.nixlore.dev> <600769.rc4888829997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600769#discussion_r4890610638
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
> @@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          --bash completions/bear.bash \
>          --fish completions/bear.fish \
>          --zsh completions/_bear
> +      install -Dm644 completions/bear.elv $out/share/elvish/lib/bear.elv

Why?

Just to clarify -- this really has nothing to do with this PR at all (this part looks great to me, thank you!). I'm wondering about what the bar is to add other shells to `installShellCompletion`. `installShellCompletion` seemingly [supports](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/in/installShellFiles/setup-hook.sh?plain=1#L137) bash, fish, zsh, and nushell right now. But other shells (oil, elvish come to mind, for example) aren't supported. What made these worth adding but not others? Maybe it's popularity?
