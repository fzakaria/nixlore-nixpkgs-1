From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intentrace: init at 0.2.4
Date: Tue, 12 Nov 2024 14:14:10 +0000
Message-ID: <354843.rc1838177409@nixpkgs.nixlore.dev>
In-Reply-To: <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
References: <354843@nixpkgs.nixlore.dev> <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354843#discussion_r1838177409
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intentrace/package.nix b/pkgs/by-name/in/intentrace/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cargoHash = "sha256-pyGcQy7p0+Vqv3Khy1hLgahcOpqnbKKmRLZcKwkvVWw=";
> +
> +  meta = {
> +    description = "Prettified Linux syscall tracing tool (like strace)";
> +    homepage = "https://github.com/sectordistrict/intentrace";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
It seems upstream currently hardcodes register names
```
error[E0609]: no field `rax` on type `&user_regs_struct`
   --> src/main.rs:326:43
    |
326 |     syscall.errno = errno_check(registers.rax);
    |                                           ^^^ unknown field
    |
    = note: available fields are: `regs`, `sp`, `pc`, `pstate`
```
