From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 18:53:25 +0000
Message-ID: <307068.rc1661427732@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1661301196@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1661301196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661427732
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
> @@ -12,10 +12,40 @@ use eyre::Context;
> [...]
> +    features: BTreeSet<String>,
> +}
> +
>  #[derive(Deserialize, Debug)]
> +struct DLOpenNote {
> +    soname: Vec<String>,
> +    feature: Option<String>,
> +    // description: Option<String>,

This is mainly a nod to the spec, which does include a description field that we don't need. I'd rather leave a comment explaining that than leave it out.
