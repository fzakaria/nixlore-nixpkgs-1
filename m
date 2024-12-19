From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Thu, 19 Dec 2024 11:38:33 +0000
Message-ID: <365493.rc1891672414@nixpkgs.nixlore.dev>
In-Reply-To: <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1891672414
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/fluent-bit.nix b/nixos/modules/services/monitoring/fluent-bit.nix
> @@ -0,0 +1,107 @@
> [...]
> +        {option}`configurationFile` takes precedence over {option}`configuration`.
> +
> +        Note: Restricted evaluation blocks access to paths outside the Nix store.
> +        This means detecting content changes for mutable paths (i.e. not input or content-addressed) can't be done.
> +        As a result, `nixos-rebuild` won't reload/restart the systemd unit when mutable path contents change.
> +        `systemctl restart fluent-bit.service` must be used instead.
> +      '';
> +      example = /etc/fluent-bit/fluent-bit.yaml;

```suggestion
      example = "/etc/fluent-bit/fluent-bit.yaml";
```
