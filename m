From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendme: init at 0.3.0
Date: Sat, 06 Jan 2024 22:23:09 +0000
Message-ID: <279002.rc1443866729@nixpkgs.nixlore.dev>
In-Reply-To: <279002.rc1443456542@nixpkgs.nixlore.dev>
References: <279002@nixpkgs.nixlore.dev> <279002.rc1443456542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279002#discussion_r1443866729
X-GitHub-Login: kirillrdy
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

indeed I've tried and I got

```
error: couldn't read /build/sendme-0.3.0-vendor.tar.gz/watchable/src/.crate-docs.md: No such file or directory (os error 2)
 --> /build/sendme-0.3.0-vendor.tar.gz/watchable/src/lib.rs:1:10
```

maybe mention somewhere around lock file to check during next update to see if lock file can be removed
