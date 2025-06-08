From: "LinuxUser393" <LinuxUser393@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Download error 28 while updating channels or installing packages
Date: Sun, 08 Jun 2025 21:57:29 +0000
Message-ID: <415122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415122
X-GitHub-Login: LinuxUser393
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of the bug
While updating the nix channel on my machine it fails when trying to resolve the cache. I then tried installing a package and the same error for a different cache.nixos.org url was returned. I then left it for a while to see if it was either an issue with my connection or an update on my OS, but I am trying to upgrade to 25.05 from 24.11 and I am encountering the same issue on two different connections.

## Steps to reproduce
I am using the following:
- Ubuntu 22.04
- Kernel 6.8.0
- Lenovo ThinkPad T14
- Nix 2.29.0 (Multi-User Install)
- System version of cURL: 7.81.0

    Result of `nix-channel --update`

        warning: ignoring the client-specified setting 'download-attempts', because it is a restricted setting and you are not a trusted user
        warning: ignoring the client-specified setting 'stalled-download-timeout', because it is a restricted setting and you are not a trusted user
        unpacking 1 channels...
        warning: ignoring the client-specified setting 'download-attempts', because it is a restricted setting and you are not a trusted user
        warning: ignoring the client-specified setting 'stalled-download-timeout', because it is a restricted setting and you are not a trusted user
        warning: error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds; retrying in 260 ms
        warning: error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds; retrying in 583 ms
        warning: error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds; retrying in 1119 ms
        warning: error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds; retrying in 2059 ms
        error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds
        error: program '/nix/store/3qh0pcp0wvqc2gd5qzir4mlfcgwmdfyy-nix-2.29.0/bin/nix-env' failed with exit code 1

    Result of `nix-channel -vvvvvvvvvv --update`

        using cache entry 'file:{"name":"nixpkgs-25.05-darwin","store":"/nix/store","url":"https://nixos.org/channels/nixpkgs-25.05-darwin"}' -> '{"etag":"\"64f5583ce38603173c0d41607c8d7261\"","storePath":"690c25wh3r41zxzvzw5gmb61wn6js28b-nixpkgs-25.05-darwin","url":"https://releases.nixos.org/nixpkgs/25.05-darwin/nixpkgs-darwin-25.05pre803654.5ac14523b6ae"}'
        warning: ignoring the client-specified setting 'download-attempts', because it is a restricted setting and you are not a trusted user
        warning: ignoring the client-specified setting 'stalled-download-timeout', because it is a restricted setting and you are not a trusted user
        performing daemon worker op: 11
        acquiring write lock on '/nix/var/nix/temproots/13199'
        performing daemon worker op: 1
        using cache entry 'file:{"name":"nixpkgs-25.05-darwin","store":"/nix/store","url":"https://nixos.org/channels/nixpkgs-25.05-darwin"}' -> '{"etag":"\"64f5583ce38603173c0d41607c8d7261\"","url":"https://releases.nixos.org/nixpkgs/25.05-darwin/nixpkgs-darwin-25.05pre803654.5ac14523b6ae"}', '/nix/store/690c25wh3r41zxzvzw5gmb61wn6js28b-nixpkgs-25.05-darwin'
        using cache entry 'file:{"name":"nixexprs.tar.xz","store":"/nix/store","url":"https://releases.nixos.org/nixpkgs/25.05-darwin/nixpkgs-darwin-25.05pre803654.5ac14523b6ae/nixexprs.tar.xz"}' -> '{"etag":"\"34f07d1799419295ce257603f71ec870\"","storePath":"gg7dayixpdi4hf9agjc14zm8f8bqxqh0-nixexprs.tar.xz","url":"https://releases.nixos.org/nixpkgs/25.05-darwin/nixpkgs-darwin-25.05pre803654.5ac14523b6ae/nixexprs.tar.xz"}'
        performing daemon worker op: 11
        performing daemon worker op: 1
        using cache entry 'file:{"name":"nixexprs.tar.xz","store":"/nix/store","url":"https://releases.nixos.org/nixpkgs/25.05-darwin/nixpkgs-darwin-25.05pre803654.5ac14523b6ae/nixexprs.tar.xz"}' -> '{"etag":"\"34f07d1799419295ce257603f71ec870\"","url":"https://releases.nixos.org/nixpkgs/25.05-darwin/nixpkgs-darwin-25.05pre803654.5ac14523b6ae/nixexprs.tar.xz"}', '/nix/store/gg7dayixpdi4hf9agjc14zm8f8bqxqh0-nixexprs.tar.xz'
        unpacking 1 channels...
        warning: ignoring the client-specified setting 'download-attempts', because it is a restricted setting and you are not a trusted user
        warning: ignoring the client-specified setting 'stalled-download-timeout', because it is a restricted setting and you are not a trusted user
        warning: error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds; retrying in 297 ms
        warning: error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds; retrying in 681 ms
        warning: error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds; retrying in 1072 ms
        warning: error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds; retrying in 2379 ms
        error: unable to download 'https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo': Timeout was reached (28) Resolving timed out after 5000 milliseconds
        error: program '/nix/store/3qh0pcp0wvqc2gd5qzir4mlfcgwmdfyy-nix-2.29.0/bin/nix-env' failed with exit code 1

    Contents of `~/.config/nix/nix.conf`

        experimental-features = nix-command
        connect-timeout = 60000
        stalled-download-timeout = 60000
        download-attempts = 10

    Result of `curl "https://cache.nixos.org/grg9cnxl08hi6s82hjrghlrzwvcnj0gz.narinfo"`

        404

    Result of `time ping cache.nixos.org -c 1`

        PING dualstack.v2.shared.global.fastly.net (199.232.90.217) 56(84) bytes of data.
        64 bytes from 199.232.90.217 (199.232.90.217): icmp_seq=1 ttl=53 time=19.0 ms

        --- dualstack.v2.shared.global.fastly.net ping statistics ---
        1 packets transmitted, 1 received, 0% packet loss, time 0ms
        rtt min/avg/max/mdev = 19.025/19.025/19.025/0.000 ms

        real	0m5.117s
        user	0m0.003s
        sys	0m0.005s

## Expected Behavior
I expected setting `connect-timeout` in my nix.conf to something larger than 5 seconds would increase the timeout duration for resolving the links, but it would appear not. I also tried it in /etc/nix/nix.conf I added `stalled-download-timeout` and `download-attempts` to see if they would have any affect, but they didn't other than confirming that the config file was loaded by adding the warnings at the top.
I would think that nix uses it's own bundled downloader rather than the one on the OS, but I tested curl anyways and the result is the same as what shows up on my browser.
I tried to figure out how long it takes to resolve cache.nixos.org, and I never saw a time under 0m5.088s with a ping of about 20ms. This would make sense as it is slightly longer than the 5 second default for `connect-timeout`, but changing that value in the config doesn't affect it.
Lastly, I was trying to install MPV using `nix-env -iA nixpkgs.mpv` while I was diagnosing this, and it failed at least 50 times as I had it on a loop to see if it was just random network issues, and it eventually resolved the connection and was able to download just fine, so this appears to be an issue with just the timeout for resolving cache.nixos.org.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415122
