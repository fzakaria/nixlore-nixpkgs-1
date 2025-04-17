From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 5.2.2 -> 5.3.1
Date: Thu, 17 Apr 2025 12:03:02 +0000
Message-ID: <378885.c2812650330@nixpkgs.nixlore.dev>
In-Reply-To: <378885@nixpkgs.nixlore.dev>
References: <378885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378885#issuecomment-2812650330
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 matomo.passthru.tests on aarch64-linux is failing
```
       > machine # curl: (22) The requested URL returned error[  919.409067] nginx[970]: 2025/03/25 23:32:21 [error] 970#970: *5 upstream timed out (110: Connection timed out) while reading response header from upstream, client: ::1, server: matomo.machine, request: "GET / HTTP/1.1", upstream: "fastcgi://unix:/run/phpfpm/matomo.sock", host: "localhost"
       > machine # : 504
       > machine: output:
       > Test "welcome screen loads" failed with error: "command `curl -sSfL http://localhost/ | grep '<title>Matomo[^<]*Installation'` failed (exit code 1)"
       > cleanup
       > kill machine (pid 11)
       > qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/bin/python3.12)
       > kill vlan (pid 9)
       > (finished: cleanup, in 0.02 seconds)
       For full logs, run 'nix log /nix/store/vsbf8dw8qdc896kjc0vwf2ns7z3vlv3b-vm-test-run-matomo.drv'.
```
