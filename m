From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Fri, 17 Jul 2026 00:44:57 +0000
Message-ID: <308801.rc3599666854@nixpkgs.nixlore.dev>
In-Reply-To: <308801.patch.32bf051ba48d@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev> <308801.patch.32bf051ba48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#discussion_r3599666854
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -0,0 +1,2077 @@
> [...]
> +        .context("/run/current-system/sw/bin is missing")?;
> +
> +    let os_release = parse_os_release().context("Failed to parse os-release")?;
> +
> +    let distro_id_re = Regex::new(format!("^\"?{}\"?$", distro_id).as_str())
> +        .context("Invalid regex for distro ID")?;
> +
> +    // This is a NixOS installation if it has /etc/NIXOS or a proper /etc/os-release.

> if it has /etc/NIXOS **or** a proper /etc/os-release

@jmbaur This says `OR`. If it has only one of them, is it still a NixOS installation?

If yes, the code is wrong:

`&& !os_release....` short-circuiting `&&` is implemented below, but

```rust
let os_release = parse_os_release().context("Failed to parse os-release")?;
```

unconditonally fails if `/etc/os-release` doesn't exist.

The original Perl implemented a proper `OR`:

```perl
die "This is not a NixOS installation!\n" unless
    -f "/etc/NIXOS" || (read_file("/etc/os-release", err_mode => 'quiet') // "") =~ /ID=nixos/s;
```

https://github.com/NixOS/nixpkgs/commit/f9e2af1e8b62809e9af9acc92826c29f63db8043

---

This change broke deploying with NixOps (in my case, 1.7) to Hetzner, which only creates `/etc/NIXOS` in the target machine's `/mnt` `chroot`, before calling `switch-to-configuration`.
