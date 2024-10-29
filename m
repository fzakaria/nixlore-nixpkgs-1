From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Tue, 29 Oct 2024 11:51:29 +0000
Message-ID: <351928.rc1820649739@nixpkgs.nixlore.dev>
In-Reply-To: <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1820649739
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -0,0 +1,293 @@
> [...]
> +    };
> +
> +    let Ok(Object::Elf(e)) = goblin::Object::parse(&buf) else {
> +        return false;
> +    };
> +
> +    !e.is_64
> +}

This if-return can be simplified by returning `Option<bool>` and use it as `is_32_bit(..) == Some(true)`.
```suggestion
// Be as pessimistic as possible, at least for now.
fn is_32_bit(path: &Path) -> Option<bool> {
    let mut f = File::open(path).ok()?;
    let Hint::Elf(hint) = goblin::peek(&mut f).ok()? else {
        return None;
    };
    if let Some(is64) = hint.is_64 {
        return Some(!is64);
    }
    let mut buf = Vec::new();
    f.read_to_end(&mut buf).ok()?;
    let elf = goblin::Elf::parse(&buf).ok()?;
    Some(!elf.is_64)
}
```
