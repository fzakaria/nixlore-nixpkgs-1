From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos-option: cleanup and linting
Date: Mon, 18 Nov 2024 16:43:12 +0000
Message-ID: <355748.rc1846924209@nixpkgs.nixlore.dev>
In-Reply-To: <355748.rc1842563111@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev> <355748.rc1842563111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748#discussion_r1846924209
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/src/nixos-option.cc b/pkgs/tools/nix/nixos-option/src/nixos-option.cc
> @@ -583,67 +590,75 @@ void printOne(Context & ctx, Out & out, const std::string & path)
> [...]
> +        std::vector<std::string> args;
> +
> +        struct MyArgs : nix::LegacyArgs, nix::MixEvalArgs
> +        {
> +            MyArgs(const MyArgs& other) = default;
> +            MyArgs(MyArgs&& other) noexcept = default;
> +            auto operator=(const MyArgs& other) noexcept -> MyArgs& = default;
> +            auto operator=(MyArgs&& other) noexcept -> MyArgs& = default;

Huh, alright. I guessed wrong.

It's not obvious to me why the move assignment is missing by default.
Maybe the base classes from nix are copy-assignable, but not move-assignable?
