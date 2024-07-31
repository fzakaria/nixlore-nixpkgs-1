From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd: remove support for legacy cgroup hierachy
Date: Wed, 31 Jul 2024 11:18:08 +0000
Message-ID: <331248.rc1698339150@nixpkgs.nixlore.dev>
In-Reply-To: <331248.patch.eabd328ae3ed@nixpkgs.nixlore.dev>
References: <331248@nixpkgs.nixlore.dev> <331248.patch.eabd328ae3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331248#discussion_r1698339150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -96,6 +96,14 @@
> [...]
>  
> +- the `systemd.enableUnifiedCgroupHierarchy` option has been removed.
> +  In systemd 256 support for cgroup v1 ('legacy' and 'hybrid' hierarchies) is
> +  now considered obsolete and systemd by default will refuse to boot under it.
> +  To forcibly reenable cgroup v1 support, you can `set boot.kernelParams = [
> +  "systemd.unified_cgroup_hierachy=0" "SYSTEMD_CGROUP_ENABLE_LEGACY_FORCE=1" ]`.
> +  NixOS does not officially support this configuration and might cause your
> +  system to be unbootable in future versions. You are on your own.

```suggestion
- The `systemd.enableUnifiedCgroupHierarchy` option has been removed.
  In systemd 256 support for cgroup v1 ('legacy' and 'hybrid' hierarchies) is
  now considered obsolete and systemd by default will refuse to boot under it.
  To forcibly reenable cgroup v1 support, you can
  `set boot.kernelParams = [ "systemd.unified_cgroup_hierachy=0" "SYSTEMD_CGROUP_ENABLE_LEGACY_FORCE=1" ]`.
  NixOS does not officially support this configuration and might cause your
  system to be unbootable in future versions. You are on your own.
```
lets make it easy to grep for that message
