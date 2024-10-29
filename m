From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Tue, 29 Oct 2024 12:18:25 +0000
Message-ID: <351928.rc1820689270@nixpkgs.nixlore.dev>
In-Reply-To: <351928.rc1820649739@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.rc1820649739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1820689270
X-GitHub-Login: oxalica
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

> I did this intentionally for readability. This bit is really weird and magic

I don't agree that duplicated code of error handling (noise) improves readability. But well, I don't have a strong opinion on it. If it's intentional, then leave it as is.
