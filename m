From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heliocron: init at 0.8.1
Date: Mon, 02 Sep 2024 07:12:39 +0000
Message-ID: <338936.c2323981254@nixpkgs.nixlore.dev>
In-Reply-To: <338936@nixpkgs.nixlore.dev>
References: <338936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338936#issuecomment-2323981254
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-338936]$ file ./results/heliocron/bin/heliocron 
./results/heliocron/bin/heliocron: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/5qfsgr600bry4a6431w311jv4a73v8js-glibc-2.39-52/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, not stripped
```
```
[nix-shell:~/.cache/nixpkgs-review/pr-338936]$ ./results/heliocron/bin/heliocron 
heliocron 0.8.1
A simple program for calculating sunrise, sunset and related times, which can be integrated with
cron to trigger other programs to run when these events occur

USAGE:
    heliocron [OPTIONS] <SUBCOMMAND>

OPTIONS:
    -d, --date <DATE>              Set the date for which the calculations should be run. If
                                   specified, it should be in 'yyyy-mm-dd' format, otherwise it
                                   defaults to the the current local date [default: 2024-09-02]
    -h, --help                     Print help information
    -l, --latitude <LATITUDE>      Set the latitude in decimal degrees. Positive values to the
                                   north; negative values to the south. Defaults to '51.4769' if not
                                   otherwise specified here or in ~/.config/heliocron.toml
    -o, --longitude <LONGITUDE>    Set the longitude in decimal degrees. Positive values to the
                                   east; negative values to the west. Defaults to '-0.0005' if not
                                   otherwise specified here or in ~/.config/heliocron.toml
    -t, --time-zone <TIME_ZONE>    Set the time zone. If specified, it should be in the format
                                   '[+/-]HH:MM', otherwise it defaults to the current local time
                                   zone [default: +10:00]
    -V, --version                  Print version information

SUBCOMMANDS:
    help      Print this message or the help of the given subcommand(s)
    poll      Display real time data pertaining to the Sun at the current local time
    report    Produce a full set of sunrise, sunset and other related times for the given date
                  and location
    wait      Set a delay timer which will expire when the chosen event (+/- optional offset)
                  occurs
```
