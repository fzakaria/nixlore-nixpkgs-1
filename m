From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Tue, 29 Oct 2024 12:20:33 +0000
Message-ID: <351928.rc1820692224@nixpkgs.nixlore.dev>
In-Reply-To: <351928.rc1820649739@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.rc1820649739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1820692224
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -0,0 +1,293 @@
> [...]
> +    };
> +
> +    let Ok(Object::Elf(e)) = goblin::Object::parse(&buf) else {
> +        return false;
> +    };
> +
> +    !e.is_64
> +}

I should probably clarify: I wanted to make this readable to people with little to no prior Rust experience specifically, because at some point someone is very likely to ask "hey, what is buildFHSEnv doing there" and go look at the code.
