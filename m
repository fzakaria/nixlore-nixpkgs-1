From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.2.3 -> 1.3.0
Date: Mon, 26 Aug 2024 02:52:13 +0000
Message-ID: <337324.rc1730589766@nixpkgs.nixlore.dev>
In-Reply-To: <337324.patch.49f22b076d68@nixpkgs.nixlore.dev>
References: <337324@nixpkgs.nixlore.dev> <337324.patch.49f22b076d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337324#discussion_r1730589766
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -33,50 +33,61 @@
> [...]
> -  '';
> +  patches = [
> +    # Currently, cargo.lock is broken, so we need to update it using a patch
> +    (fetchpatch {
> +      url = "https://github.com/rustdesk/rustdesk/pull/9171/commits/6a2bc35e542cdde5944501e1ef88b4005e7b3991.patch";
> +      hash = "sha256-/MGHuk7icB8frSbyKsZsjBYXp+IyngdHR5pZu3SGSO8=";
> +    })
> +  ];

Why is this needed if Cargo.lock is already vendored? Any patches required for it should be applied ahead of time. Per [this](https://github.com/NixOS/nixpkgs/blob/aabb78cb7ade02af5b8d4b07b534531972a91c0f/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file) section in our Rust documentation, you should probably be doing this instead

```suggestion
  postPatch = ''
    ln -s ${./Cargo.lock} Cargo.lock
  '';
```
