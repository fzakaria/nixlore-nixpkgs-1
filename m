From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sniffglue: add missing `meta.mainProgram` value
Date: Sun, 04 Feb 2024 16:04:30 +0000
Message-ID: <285766.c1925806151@nixpkgs.nixlore.dev>
In-Reply-To: <285766@nixpkgs.nixlore.dev>
References: <285766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285766#issuecomment-1925806151
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could use `nix build '.#sniffglue'` to build it.
```bash
$ nix build '.#sniffglue'

$ file result
result: symbolic link to /nix/store/z8vlzrjnq6k0mmc8sv12d93b36ycgvq8-sniffglue-0.16.0

$ ./result/bin/sniffglue -h
Usage: sniffglue [OPTIONS] [DEVICE]

Arguments:
  [DEVICE]  The device or file to read packets from

Options:
  -p, --promisc                   Set device to promiscuous mode
      --debugging                 Show fully dissected packets with all headers for development
  -j, --json                      Json output (unstable)
  -v, --verbose...                Increase filter sensitivity to show more (possibly less useful) packets.
                                  The default only shows few packets, this flag can be specified multiple times. (maximum: 4)
  -r, --read                      Open a pcap file instead of a device
  -n, --threads <THREADS>         Number of packet parsing threads (defaults to number of cpu cores)
      --insecure-disable-seccomp  Disable syscall filter sandbox, this flag disables security features in sniffglue, please file a bug report if you need this option
  -h, --help                      Print help
```
