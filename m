From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Mon, 30 Jun 2025 07:15:29 +0000
Message-ID: <420797.rc2174388239@nixpkgs.nixlore.dev>
In-Reply-To: <420797.rc2173884697@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.rc2173884697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2174388239
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -522,7 +522,7 @@ let
>              #
>              # https://github.com/rust-lang/cargo/pull/9169
>              # https://github.com/rust-lang/cargo/issues/8285#issuecomment-634202431
> -            cargoEnvVarTarget = replaceString "-" "_" (toUpper final.rust.cargoShortTarget);
> +            cargoEnvVarTarget = replaceString "-" "_" (toUpper final.rust.rustcTarget);

Have you tested this beyond eval? I'm not sure it's right. Looking at Cargo's code it looks a lot like the name used for configuration (which can be set in the environment) is derived from the JSON path:

https://github.com/rust-lang/cargo/blob/930b4f62cfcd1f0eabdb30a56d91bf6844b739bf/src/cargo/core/compiler/compile_kind.rs#L192-L209
