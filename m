From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lighthouse crashing on an illegal instruction
Date: Tue, 17 Oct 2023 10:34:11 +0000
Message-ID: <261609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261609
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running lighthouse in a basic config on mainnet without staking results in a coredump:

```
          PID: 2213707 (lighthouse)
           UID: 1000 (viraptor)
           GID: 100 (users)
        Signal: 4 (ILL)
     Timestamp: Tue 2023-10-17 10:23:05 UTC (3min 23s ago)
  Command Line: /nix/store/97rvpqkq585q6d2sajwcvwn9mjkf0w74-lighthouse-4.1.0/bin/lighthouse beacon_node --network mainnet --execution-endpoint http://loca>
    Executable: /nix/store/97rvpqkq585q6d2sajwcvwn9mjkf0w74-lighthouse-4.1.0/bin/lighthouse
 Control Group: /user.slice/user-1000.slice/session-41.scope
          Unit: session-41.scope
         Slice: user-1000.slice
       Session: 41
     Owner UID: 1000 (viraptor)
       Boot ID: 858d612b112345a5b08845944d514df6
    Machine ID: 65f649d2d3db485cb68e424b19704784
      Hostname: jack
       Storage: /var/lib/systemd/coredump/core.lighthouse.1000.858d612b112345a5b08845944d514df6.2213707.1697538185000000.zst (present)
  Size on Disk: 7.1M
       Message: Process 2213707 (lighthouse) of user 1000 dumped core.
                
                Module libz.so.1 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module lighthouse without build-id.
                Stack trace of thread 2213710:
                #0  0x0000555ff8a2f3ae __mulx_mont_384 (lighthouse + 0x2b0a3ae)
                #1  0x0000555ff8a2f32b mulx_mont_384 (lighthouse + 0x2b0a32b)
                #2  0x0000555ff8a27e30 POINTonE2_Uncompress_Z (lighthouse + 0x2b02e30)
                #3  0x0000555ff8a1aa62 _ZN4blst6min_pk9Signature10from_bytes17h74b3a8824ce1e84dE (lighthouse + 0x2af5a62)
                #4  0x0000555ff8a14726 _ZN3bls5impls4blst119_$LT$impl$u20$bls..generic_signature..TSignature$LT$blst..min_pk..PublicKey$GT$$u20$for$u20$bl>
                #5  0x0000555ff70ae3ef _ZN101_$LT$bls..generic_signature..GenericSignature$LT$PublicKey$C$T$GT$$u20$as$u20$ssz..decode..Decode$GT$14from_s>
                #6  0x0000555ff7569015 _ZN3ssz6decode10SszDecoder16decode_next_with17h9d405ae2c7d1fc2dE (lighthouse + 0x1644015)
                ...
```

That happens when running on:
```
vendor_id       : GenuineIntel
cpu family      : 6
model           : 69
model name      : Intel(R) Core(TM) i5-4250U CPU @ 1.30GHz
```

Illegal instruction crash would normally indicate that the crash happens due to compilation enforcing a newer instruction set than the one provided... or an actual crash?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install lighthouse from master
2. `/nix/store/97rvpqkq585q6d2sajwcvwn9mjkf0w74-lighthouse-4.1.0/bin/lighthouse beacon_node --network mainnet --execution-endpoint http://localhost:8551 --execution-jwt ~/gethjwt --checkpoint-sync-url https://mainnet.checkpoint.sigp.io --http --disable-deposit-contract-syn`
3. Crash within seconds.

### Notify maintainers

@centromere @pmw

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4, NixOS, 23.05 (Stoat), 23.05.3686.55ac2a9d2024`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261609
