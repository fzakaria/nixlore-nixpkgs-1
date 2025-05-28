From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.2 -> 2.6.3
Date: Wed, 28 May 2025 20:24:08 +0000
Message-ID: <411875.c2917519164@nixpkgs.nixlore.dev>
In-Reply-To: <411875@nixpkgs.nixlore.dev>
References: <411875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411875#issuecomment-2917519164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks the direct use of `RuntimeDirectory=` and wants us to use the symlink. Yeah, no.

```
kea-ctrl-agent[821]: 2025-05-28 20:19:29.886 INFO  [kea-ctrl-agent.dctl/821.140206239414144] DCTL_STARTING Control-agent starting, pid: 821, version: 2.6.3 (stable)
kea-ctrl-agent[821]: 2025-05-28 20:19:29.891 ERROR [kea-ctrl-agent.ctrl-agent/821.140206239414144] CTRL_AGENT_CONFIG_FAIL Control Agent configuration failed: invalid path specified: '/run/kea', supported path is '/var/run/kea'
kea-ctrl-agent[821]: 2025-05-28 20:19:29.892 FATAL [kea-ctrl-agent.dctl/821.140206239414144] DCTL_CONFIG_FILE_LOAD_FAIL Control-agent reason: invalid path specified: '/run/kea', supported path is '/var/run/kea'
```

    As of Kea 2.6.3, control sockets may only reside in the directory
    determined during compilation as ``"[kea-install-dir]/var/run/kea"``,
    which must also have ``0750`` access rights. This path may be overridden
    at startup by setting the environment variable ``KEA_CONTROL_SOCKET_DIR``
    to the desired path.  If a path other than this value is used in
    ``socket-name``, Kea will emit an error and refuse to start or, if already
    running, log an unrecoverable error.  For ease of use in simply omit the
    path component from ``socket-name``.
