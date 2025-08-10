From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuration options for systemd-homed
Date: Sun, 10 Aug 2025 14:36:54 +0000
Message-ID: <301337.c3172677990@nixpkgs.nixlore.dev>
In-Reply-To: <301337@nixpkgs.nixlore.dev>
References: <301337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301337#issuecomment-3172677990
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> given how homed users require the user's password in plaintext for modification

This turned out to be incorrect! `homectl` has a `--offline` option (and associated `SD_HOMED_UPDATE_OFFLINE` flag in the D-Bus API) for non-interactive record updating:

```
--offline
           Do not attempt to update the copy of the user record and blob directory that is embedded
           inside of the home area. This allows for operation on home areas that are absent, or without
           needing to authenticate as the user being modified.

           Added in version 256.
```

With that in mind, I made a small proof of concept [service] and [module] to prototype how "declarative systemd-homed users" could theoretically work. It requires adopting an existing `systemd-homed` user and supports managing their `realName`, `emailAddress`, and `location` properties. Theoretically it can be extended to create and delete accounts, and support more [properties] like SSH public keys, shell, environment variables etc.

But this approach won't work for managing any property that affects the home area storage in any way, e.g. passwords (or other authentication mechanisms like recovery keys), storage types, things like that. For user creation it's possible to supply an *initial* password and storage configuration, but it will have to be plaintext, and it won't be possible to manage it after creation without having the existing password in plaintext. (perhaps this can be considered a positive on a fully immutable system: deploy a system image with a known initial password for the user account, then require changing it on login, while keeping the base system immutable and using userborn for all other users)

[service]: https://github.com/andre4ik3/homed-reconciler/blob/master/src/main.rs
[module]: https://github.com/andre4ik3/homed-reconciler/blob/master/module.nix
[properties]: https://systemd.io/USER_RECORD/
