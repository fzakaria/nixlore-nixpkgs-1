From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Sat, 18 Jul 2026 20:22:52 +0000
Message-ID: <308801.rc3609128461@nixpkgs.nixlore.dev>
In-Reply-To: <308801.rc3599666854@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev> <308801.rc3599666854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#discussion_r3609128461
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

PR:

* #543312
