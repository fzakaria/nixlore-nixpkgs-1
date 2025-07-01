From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: 5.5.1 breaks cdi
Date: Tue, 01 Jul 2025 16:17:26 +0000
Message-ID: <417312.c3024705964@nixpkgs.nixlore.dev>
In-Reply-To: <417312@nixpkgs.nixlore.dev>
References: <417312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417312#issuecomment-3024705964
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Cause

Caused by https://github.com/containers/podman/pull/25717.

Now they get default value from the config file:

https://github.com/containers/podman/blob/dce36131ae7ce0211cf8222ab84c63c7f0ea78de/cmd/podman/root.go#L573

And by default, it's **only `/etc/cdi`**:

https://github.com/containers/common/blob/c156ac84320ee1e3f6baa1a2e7d637b464525e5a/pkg/config/default.go#L105

The value is finally applied in `DevicesFromPath` with `cdi.WithSpecDirs`:

https://github.com/containers/podman/blob/dce36131ae7ce0211cf8222ab84c63c7f0ea78de/pkg/specgen/generate/config_linux.go#L30

Before that PR, `cdi.WithSpecDirs` is not set. Falling back to default behavior from cncf-tags/container-device-interface, which is **`/etc/cdi` and `/var/run/cdi`**.

https://github.com/cncf-tags/container-device-interface/blob/fc17f514320237420424663de905720e11b1668b/pkg/cdi/spec-dirs.go#L26-L31

## Simple Solution

Set `cdi_spec_dirs` in `/etc/containers/containers.conf`:

```nix
  virtualisation.containers.containersConf.settings.engine.cdi_spec_dirs = [
    "/etc/cdi"
    "/var/run/cdi"
  ];
```

## Hard Solution

Patch [`DefaultCdiSpecDirs` from containers/common](https://github.com/containers/common/blob/c156ac84320ee1e3f6baa1a2e7d637b464525e5a/pkg/config/default.go#L105) to set the default value as ["/etc/cdi", "/var/run/cdi"].

Or even harder, set the default value to empty, to read from cncf-tags/container-device-interface.
