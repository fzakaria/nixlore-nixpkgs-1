From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendme: init at 0.3.0
Date: Sat, 06 Jan 2024 19:48:48 +0000
Message-ID: <279002.rc1443844635@nixpkgs.nixlore.dev>
In-Reply-To: <279002.rc1443456542@nixpkgs.nixlore.dev>
References: <279002@nixpkgs.nixlore.dev> <279002.rc1443456542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279002#discussion_r1443844635
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sendme/default.nix b/pkgs/tools/networking/sendme/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "n0-computer";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-UaAiHGeSqy4kHO9CZX3kYeECZDo45web6yMbBRVnlhQ=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

hello @kirillrdy I forgot about this, thanks for the quick review!

There's an upstream crate (`sendme -> iroh -> watchable`) that makes using `cargo vendor` with the `cargoHash` method not buildable. A new version of `watchable` is fixed, I have a PR waiting in `iroh` now, and it can then eventually be fixed in `sendme`, but for now I've just commited the Cargo.lock file (can be removed in the future when this is all resolved)
