From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 16:36:55 +0000
Message-ID: <307068.rc1661301196@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.6f959a9e9607@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.6f959a9e9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661301196
X-GitHub-Login: philiptaron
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

Remove?
