From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binsider: init at 0.1.0
Date: Wed, 11 Sep 2024 16:40:42 +0000
Message-ID: <341193.rc1755152510@nixpkgs.nixlore.dev>
In-Reply-To: <341193.rc1755125754@nixpkgs.nixlore.dev>
References: <341193@nixpkgs.nixlore.dev> <341193.rc1755125754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341193#discussion_r1755152510
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binsider/package.nix b/pkgs/by-name/bi/binsider/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoHash = "sha256-lXYTZ3nvLrfEgo7AY/qSQYpXsyrdJuQQw43xREezNn0=";
> +
> +  # Tests need the executable in target/debug/
> +  preCheck = ''
> +    cargo build
> +  '';
> +
> +  meta = with lib; {

Adding this now, thanks. I've even marked it broken for Darwin, as the `WaitStatus::PTraceSyscall` variant only exists on Linux and Android.
