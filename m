From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos-option: cleanup and linting
Date: Mon, 18 Nov 2024 16:32:22 +0000
Message-ID: <355748.rc1846907812@nixpkgs.nixlore.dev>
In-Reply-To: <355748.rc1842563111@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev> <355748.rc1842563111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748#discussion_r1846907812
X-GitHub-Login: Mic92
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

Do you think the lint is useful in general?
