From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add iroh service
Date: Thu, 04 Jul 2024 19:36:55 +0000
Message-ID: <324648.c2209492885@nixpkgs.nixlore.dev>
In-Reply-To: <324648@nixpkgs.nixlore.dev>
References: <324648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324648#issuecomment-2209492885
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cameronfyfe I am slowly chipping away at an `iroh` service; I think I recall mentioning this plan a long while back and you expressing interest (might be a hallucination, though, in which case sorry for bugging you). If that's right, feel free to let me know what needs improving and/or fixing as I am new to module development.

I'm currently taking aim at `iroh 0.19.0` and trying to get it running with a systemd "dynamic user". The single current test is currently b0rked:

```
$ nix-build -A nixosTests.iroh
```
gives:
```
error: builder for '/nix/store/0vajl5gn0lhk0sgq1rpp1h71kr77wdlz-vm-test-run-iroh.drv' failed with exit code 1;
       last 10 log lines:
       > write # Caused by:
       > write #     iroh is not running, please start it
       > write # [    6.060457] su[899]: pam_unix(su:session): session closed for user alice
       > write: output:
       > Test "Add and retrieve data" failed with error: "command `su -- alice -l -c 'iroh blob add test-data'` failed (exit code 1)"
```
It's a work in progress...
