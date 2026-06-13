From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Sat, 13 Jun 2026 11:07:45 +0000
Message-ID: <303078.c4698342707@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-4698342707
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[dbus-broker-logging.patch](https://github.com/user-attachments/files/28911250/dbus-broker-logging.patch) applied with
```nix
    services.dbus = {
      brokerPackage = pkgs.dbus-broker.overrideAttrs (old: {
        patches =
          (old.patches or [ ])
          ++ [
            ./dbus-broker-logging.patch
          ];
      });
    };
```

should filter out just the actual duplicates: it skips the warning if the canonicalized paths are the same. (I've had this applied for a while, kind of forgot about it)

(Haven't tried upstreaming this: it seems like a pretty niche problem outside NixOS...)
