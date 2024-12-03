From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 01:11:42 +0000
Message-ID: <317026.rc1866840508@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866840508
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/grub.rs b/pkgs/by-name/in/install-grub-ng/src/grub.rs
> @@ -0,0 +1,325 @@
> [...]
> +        };
> +
> +        Some(format!(
> +            "{} {}",
> +            ty.to_flag(),
> +            components.as_path().display()
> +        ))
> +    }

Don't need to mess with components here:
```suggestion
    fn provided_search(device: &Path) -> Option<String> {
        // If the provided dev is identifying the partition using a label or uuid,
        // we should get the label / uuid and ask Grub to do a proper search
        let flag = match device.to_str() {
            Some(s) if s.starts_with("/dev/disk/by-label/") => "--label",
            Some(s) if s.starts_with("/dev/disk/by-uuid/") => "--fs-uuid",
            _ => return None,
        };
    
        Some(format!(
            "{}={}",
            flag,
            device.file_name()?.to_str().expect("path basename must be valid UTF-8")
        ))
    }
```
