From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Fri, 06 Dec 2024 02:32:43 +0000
Message-ID: <317026.rc1872483730@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1866859498@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1866859498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1872483730
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder.rs b/pkgs/by-name/in/install-grub-ng/src/builder.rs
> @@ -0,0 +1,153 @@
> [...]
> +impl<'conf> Builder<'conf> {
> +    pub fn new(mut config: Config<'conf>, default_config: &'conf Path) -> Result<Self> {
> +        let dry_run = std::env::var("DRY_RUN").as_deref() == Ok("true");
> +
> +        if !dry_run {
> +            let grub = config.boot_path.join("grub");
> +            fs::create_dir_all(&grub)?;
> +            fs::set_permissions(&grub, fs::Permissions::from_mode(0o700))?;

If `create_dir_all` creates any parent directories, they won't use the permission we set just below.

I'm not sure what's the best thing to do here.
