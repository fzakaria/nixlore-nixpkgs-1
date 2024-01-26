From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flare-signal errors on launch: The communication with Libsecret failed.
Date: Fri, 26 Jan 2024 22:53:08 +0000
Message-ID: <284129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284129
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
flare-signal seems to throw an error on launch

### Steps To Reproduce
Steps to reproduce the behavior:
1. start flare-signal
2. find an error:
> The communication with Libsecret failed.
DBus(
    Service(
        ZBus(
            MethodError(
                OwnedErrorName(
                    ErrorName(
                        Str(
                            Owned(
                                "org.freedesktop.DBus.Error.ServiceUnknown",
                            ),
                        ),
                    ),
                ),
                Some(
                    "The name org.freedesktop.secrets was not provided by any .service files",
                ),
                Msg {
                    type: Error,
                    sender: UniqueName(
                        Str(
                            Borrowed(
                                "org.freedesktop.DBus",
                            ),
                        ),
                    ),
                    reply-serial: 2,
                    body: Signature(
                        "s",
                    ),
                },
            ),
        ),
    ),
)

3. application window still seems to be there, tho given there has been no authentication it's kind of useless

### Expected behavior
no crash

### Screenshots
-

### Additional context
nixpkgs: unstable

### Notify maintainers

@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0-zen2, NixOS, 24.05 (Uakari), 24.05.20240123.b43bb23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kiara): `"home-manager"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ildml01gk7v91fba35whklllfi343lvq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284129
