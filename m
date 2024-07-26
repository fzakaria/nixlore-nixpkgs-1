From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 09:29:31 +0000
Message-ID: <324127.rc1692774253@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1692739473@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1692739473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692774253
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,316 @@
> [...]
> +    runCommand "immich-geodata"
> +      {
> +        outputHash = "sha256-imqSfzXaEMNo9T9tZr80sr/89n19kiFc8qwidFzRUaY=";
> +        outputHashMode = "recursive";
> +        nativeBuildInputs = [ cacert ];
> +
> +        meta.license = lib.licenses.cc-by-40;
> +      }

You mean split this into 5 different derivations just to combine them again at the end? I don't really see any benefit. Just requires juggling 5 different sha hashes instead of one
