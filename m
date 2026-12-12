From: "yueyinqiu" <yueyinqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub: init at 2.3.1
Date: Sat, 12 Dec 2026 09:42:50 +0000
Message-ID: <601219.rc4897967501@nixpkgs.nixlore.dev>
In-Reply-To: <601219.patch.2d46b5af7a8e@nixpkgs.nixlore.dev>
References: <601219@nixpkgs.nixlore.dev> <601219.patch.2d46b5af7a8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601219#discussion_r4897967501
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212094250.Vg8VkuBDH_S_tJoA-7-V-14z6lmTHNoMLv7eL9n0vTA@z>

> diff --git a/pkgs/by-name/su/sub/package.nix b/pkgs/by-name/su/sub/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "juanibiapina";
> +    repo = "sub";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-iE8b912YGlJ3ibezxScrc9T0up7jVjECPWtbr0edIuo=";
> +  };
> +
> +  cargoHash = "sha256-xssWBuVJceVzP60cg2ONtJ8Q4QQI5RRu+DHf2LCkNAE=";

By the way, I went with `cargoHash` here, but I have a question: would `cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock"` be acceptable instead? Upstream ships a `Cargo.lock`, so pointing at it directly feels more natural to me. However, I couldn't find precedent for this form.
