From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: 2.12.2 -> 2.13.2
Date: Sun, 27 Oct 2024 04:52:33 +0000
Message-ID: <323882.rc1817981475@nixpkgs.nixlore.dev>
In-Reply-To: <323882.rc1799598996@nixpkgs.nixlore.dev>
References: <323882@nixpkgs.nixlore.dev> <323882.rc1799598996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323882#discussion_r1817981475
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/insulator2/default.nix b/pkgs/applications/misc/insulator2/default.nix
> @@ -20,50 +21,65 @@
> [...]
>  
> +  patches = [
> +    # see: https://github.com/andrewinci/insulator2/pull/733
> +    (fetchpatch {
> +      name = "fix-rust-1.80.0";
> +      url = "https://github.com/andrewinci/insulator2/commit/7dbff0777c4364eec68cf90488d99f06b11dfa98.patch";
> +      hash = "sha256-P8rBufYpREP5tOO9vSymvms4f2JbsUEjK7/yn9P7gYk=";
> +    })

Commit from a GitHub PR isn't guaranteed to be stable. Upstream author may require you to do a force push which may break the visibility of this commit hash. Thus it would be better to add a patch in this repo instead.

And since you already have Cargo.lock here, you can patch Cargo.toml only, and copy Cargo.lock
