From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cupsd: CUPS cannot resolve mDNS printer addresses via avahi: System error
Date: Thu, 13 Nov 2025 17:28:57 +0000
Message-ID: <395253.c3528919999@nixpkgs.nixlore.dev>
In-Reply-To: <395253@nixpkgs.nixlore.dev>
References: <395253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395253#issuecomment-3528919999
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that was a wild ride. Suddenly could not print, I already had `services.avahi.nssmdns4` enabled but even pinging the printer was failing:

```
~> ping c821EE600000.local
ping: c821EE600000.local: System error
```

Some extra digging, it was having issues finding the libraries under the current system:
```
~> LD_DEBUG=libs getent hosts c821EE600000.local 2>&1 | grep mdns
    165925:     find library=libnss_mdns4_minimal.so.2 [0]; searching
    165925:       trying file=/nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libnss_mdns4_minimal.so.2
    165925:       trying file=/nix/store/16hvpw4b3r05girazh4rnwbw0jgjkb4l-xgcc-14.3.0-libgcc/lib/libnss_mdns4_minimal.so.2
    165925:     find library=libnss_mdns4.so.2 [0]; searching
    165925:       trying file=/nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libnss_mdns4.so.2
    165925:       trying file=/nix/store/16hvpw4b3r05girazh4rnwbw0jgjkb4l-xgcc-14.3.0-libgcc/lib/libnss_mdns4.so.2
```

(`ls /run/current-system/sw/lib/*mdns*` was returning nothing)

So after enabling `services.avahi.nssmdns6` too (why not) and adding the following package to the system, it started working again:

```
  environment.systemPackages = with pkgs; [
    nssmdns
  ];
```

Not sure why this is not done by the enabled options already, but still, this was a workaround for me.
