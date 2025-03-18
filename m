From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: implement panic-on-fail interpreterless
Date: Tue, 18 Mar 2025 11:02:29 +0000
Message-ID: <390698.c2732725155@nixpkgs.nixlore.dev>
In-Reply-To: <390698@nixpkgs.nixlore.dev>
References: <390698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390698#issuecomment-2732725155
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to have initrd not depend on an interpreter like bash being present.

For the record, there are other script-based services in systemd initrd. But yea this is a step in that direction :)

I think the `dd` output summary will be a bit of log spam. It'll probably output something like this to the journal.

```
0+1 records in
0+1 records out
1 byte copied, 2.017e-05 s, 49.6 kB/s
```

We could instead do something like this maybe:

```
        serviceConfig = {
          Type = "oneshot";
          ExecStart = "${pkgs.coreutils}/bin/echo c";
          StandardOutput = "file:/proc/sysrq-trigger";
        };
```

Haven't tested it, but I assume it would work.

EDIT: I just realized how silly it is to worry about log spam in a service that crashes the kernel...
