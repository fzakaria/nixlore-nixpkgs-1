From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 16:40:19 +0000
Message-ID: <307068.rc1661304280@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.6f959a9e9607@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.6f959a9e9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661304280
X-GitHub-Login: philiptaron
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

The use of mutation and error returns makes me queasy, since this function now can both return an error and mutate its inputs. Since I see that's the pattern with most of the other functions in this file, it's fine, but as a general rule, it's better to do one validation pass (which returns _all_ the errors that could occur, rather than just the first!), then have the rest of the code assert and assume.
