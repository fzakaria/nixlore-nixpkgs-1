From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Mon, 30 Jun 2025 07:35:01 +0000
Message-ID: <420797.rc2174420965@nixpkgs.nixlore.dev>
In-Reply-To: <420797.rc2173884697@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.rc2173884697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2174420965
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -522,7 +522,7 @@ let
>              #
>              # https://github.com/rust-lang/cargo/pull/9169
>              # https://github.com/rust-lang/cargo/issues/8285#issuecomment-634202431
> -            cargoEnvVarTarget = replaceString "-" "_" (toUpper final.rust.cargoShortTarget);
> +            cargoEnvVarTarget = replaceString "-" "_" (toUpper final.rust.rustcTarget);

**Edit**: This is not correct

Hmm, I thought it was an obvious typo.

Without this change, eval fails for `rust-hypervisor-firmware` with this very funny error message: https://github.com/NixOS/nixpkgs/actions/runs/15958033841/job/45006880188#step:5:955

```
       error: the string 'CARGO_TARGET_IIHHC9567HBMDYIJQY88H56SRH5Q9H30_X86_64_UNKNOWN_NONE_RUSTFLAGS' is not allowed to refer to a store path (such as 'iihhc9567hbmdyijqy88h56srh5q9h30-x86_64-unknown-none.json')
```

This is ... not how cargo environment variables work.

What was supposed to happen is the key `target.x86_64-unknown-none.rustflags` is uppercased and underscored, and prepended with `CARGO_`. The right way to set target specific config options in `.cargo/config.toml` is `[target."${stdenv.*Platform.rust.rustcTarget}"]`, so the same goes for `CARGO_TARGET_*` environment variables.

I'll move this change to a separate PR though.
