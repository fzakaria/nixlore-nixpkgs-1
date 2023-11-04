From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: reimplement enableRealtime and disable it by default
Date: Sat, 04 Nov 2023 13:08:51 +0000
Message-ID: <265448.rc1382390101@nixpkgs.nixlore.dev>
In-Reply-To: <265448.patch.07009f0fc616@nixpkgs.nixlore.dev>
References: <265448@nixpkgs.nixlore.dev> <265448.patch.07009f0fc616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265448#discussion_r1382390101
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -45,7 +45,9 @@ in {
>      enableRealtime = mkEnableOption (lib.mdDoc ''
>        add CAP_SYS_NICE capability on `sway` binary for realtime scheduling
>        privileges. This may improve latency and reduce stuttering, specially in
> -      high load scenarios'') // { default = true; };
> +      high load scenarios.
> +      Enabling this option will allow any program run by `@users` group to

```suggestion
      Enabling this option will allow any program run by the "users" group to
```

@group is PAM-specific syntax, right?  That's an implementation detail.
