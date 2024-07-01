From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 16:34:04 +0000
Message-ID: <307068.rc1661298584@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.6f959a9e9607@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.6f959a9e9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661298584
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
> @@ -231,26 +237,20 @@ fn handle_path(
> 
>  fn main() -> eyre::Result<()> {
>      let args: Vec<String> = env::args().collect();
> -    let input =
> -        fs::File::open(&args[1]).wrap_err_with(|| format!("failed to open file {:?}", &args[1]))?;
> +    let input = serde_json::from_slice::<Vec<StoreInput>>(&fs::read(&args[1])?)?;

The exact file that failed to parse looks interesting (as it did in the previous version)
```suggestion
    let contents = fs::read(&args[1]).wrap_err_with(|| format!("failed to open file {:?}", &args[1]))?;
    let input = serde_json::from_slice::<Vec<StoreInput>>(&contents).wrap_err_with(|| format!("failed to parse JSON in {:?}", &args[1])?;
