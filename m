From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 18:57:28 +0000
Message-ID: <307068.rc1661431841@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1661304280@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1661304280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661431841
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
> @@ -48,13 +78,34 @@ impl<T: Clone + Eq + Hash> NonRepeatingQueue<T> {
> [...]
>      source: P,
>      elf: Elf,
> -    queue: &mut NonRepeatingQueue<Box<Path>>,
> -) {
> +    contents: &[u8],
> +    dlopen: &Option<DLOpenConfig>,
> +    queue: &mut NonRepeatingQueue<StorePath>,
> +) -> eyre::Result<()> {

Such a refactor would be welcome :) I don't think it's strictly necessary for this PR though.
