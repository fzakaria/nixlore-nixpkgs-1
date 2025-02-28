From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.13.2 -> 1.16.2
Date: Fri, 28 Feb 2025 14:05:30 +0000
Message-ID: <379002.c2690732957@nixpkgs.nixlore.dev>
In-Reply-To: <379002@nixpkgs.nixlore.dev>
References: <379002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379002#issuecomment-2690732957
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the implications of disabling electron fuses though. We can keep them on for MacOS. As for Linux, here's what we'd disable:

```
  await flipFuses(electronBinaryPath, {
    version: FuseVersion.V1,
    [FuseV1Options.RunAsNode]: false,
    [FuseV1Options.EnableNodeOptionsEnvironmentVariable]: false,
    [FuseV1Options.EnableNodeCliInspectArguments]: electronEnableInspect,
  });
```

[From Fuses docs](https://www.electron.build/tutorials/adding-electron-fuses.html):

> The runAsNode fuse toggles whether the ELECTRON_RUN_AS_NODE environment variable is respected or not. Please note that if this fuse is disabled then process.fork in the main process will not function as expected as it depends on this environment variable to function. Instead, we recommend that you use [Utility Processes](https://github.com/electron/electron/blob/main/docs/api/utility-process.md), which work for many use cases where you need a standalone Node.js process (like a Sqlite server process or similar scenarios).

> The nodeOptions fuse toggles whether the [NODE_OPTIONS](https://nodejs.org/api/cli.html#node_optionsoptions) and [NODE_EXTRA_CA_CERTS](https://github.com/nodejs/node/blob/main/doc/api/cli.md#node_extra_ca_certsfile) environment variables are respected. The NODE_OPTIONS environment variable can be used to pass all kinds of custom options to the Node.js runtime and isn’t typically used by apps in production. Most apps can safely disable this fuse.

> The nodeCliInspect fuse toggles whether the --inspect, --inspect-brk, etc. flags are respected or not. When disabled it also ensures that SIGUSR1 signal does not initialize the main process inspector. Most apps can safely disable this fuse.

(The last one is always `false` as per the [code](https://github.com/podman-desktop/podman-desktop/blob/dfc68737cfb7f3a25fdf9e0b31f76f2c2a292e61/.electron-builder.config.cjs#L55).)

I think for podman-desktop it should be fine to let these as-is (default on), since it's just a UI app. But I am not 100% sure. I will definitely at least try to limit this to Linux.
