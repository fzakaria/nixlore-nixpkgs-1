From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustHelloWorld: init at 0.1.0
Date: Thu, 01 May 2025 09:07:47 +0000
Message-ID: <403246.rc2070020726@nixpkgs.nixlore.dev>
In-Reply-To: <403246.patch.c6df874c6037@nixpkgs.nixlore.dev>
References: <403246@nixpkgs.nixlore.dev> <403246.patch.c6df874c6037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403246#discussion_r2070020726
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rust-hello-world/default.nix b/pkgs/tools/misc/rust-hello-world/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A minimal Rust hello world binary";
> +    homepage = "https://codeberg.org/Hypernova/rust-hello-world";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [];
> +    mainProgram = "rust-hello-world";
> +  };

```suggestion
  meta = {
    description = "A minimal Rust hello world binary";
    homepage = "https://codeberg.org/Hypernova/rust-hello-world";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [];
    mainProgram = "rust-hello-world";
  };
```
We deprecated the `with lib;` a while ago because it allegedly slows down eval and certainly can cause weird effects with scope collisions.
