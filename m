From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Wed, 05 Jun 2024 10:53:20 +0000
Message-ID: <313671.c2149496409@nixpkgs.nixlore.dev>
In-Reply-To: <313671@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#issuecomment-2149496409
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far the module works. More settings (especially those that have reasonable default values, e.g. outputs and capture interfaces) should be added.

The `suricata-update` service requires the `--no-test` flag due to a strange directory in `/tmp` that does not exist. Running the configuration test manually or as a pre-start command in the `suricata` service works.

<pre>
&lt;Debug&gt; -- Running /nix/store/yl0wn8qb2xhvdzdfans0dpxc6wxw4q14-suricata-7.0.3/bin/suricata -T -l /tmp/tmp8ne__xct -c /nix/store/mab2fg08xc7pnyx0lw52s6dydbkxdmgy-suricata.yaml -S /var/lib/suricata/rules/suricata.rules; env={'MEMORY_PRESSURE_WRITE': 'c29tZSAyMDAwMDAgMjAwMDAwMAA=', 'PWD': '/', 'LOGNAME': 'suricata', 'SYSTEMD_EXEC_PID': '20243', 'LANG': 'en_US.UTF-8', 'MEMORY_PRESSURE_WATCH': '/sys/fs/cgroup/system.slice/suricata-update.service/memory.pressure', 'INVOCATION_ID': '9c65a51185cc4ac89453ac78948e7134', 'USER': 'suricata', 'TZDIR': '/nix/store/i6nk8llh46f2xjzc5h8j83kwwr1w3kx0-tzdata-2024a/share/zoneinfo', 'SHLVL': '1', 'LOCALE_ARCHIVE': '/nix/store/d2nnadv7fdvains3rziq8lkpzw7anh9x-glibc-locales-2.38-44/lib/locale/locale-archive', 'JOURNAL_STREAM': '8:92251', 'PATH': '/nix/store/rk067yylvhyb7a360n8k1ps4lb4xsbl3-coreutils-9.3/bin:/nix/store/q7x6rjg6ya1gsg068fxj1sgf1k2n144n-findutils-4.9.0/bin:/nix/store/r1lp9kxlrc6h7vrba90gm6i94s31xvvx-gnugrep-3.11/bin:/nix/store/29w8hg0fis0pl3j4d3v0p02aicyw10lv-gnused-4.9/bin:/nix/store/dzp7d4k1d94s1x49p9171mvcsfyxr7bj-systemd-254.6/bin:/nix/store/rk067yylvhyb7a360n8k1ps4lb4xsbl3-coreutils-9.3/sbin:/nix/store/q7x6rjg6ya1gsg068fxj1sgf1k2n144n-findutils-4.9.0/sbin:/nix/store/r1lp9kxlrc6h7vrba90gm6i94s31xvvx-gnugrep-3.11/sbin:/nix/store/29w8hg0fis0pl3j4d3v0p02aicyw10lv-gnused-4.9/sbin:/nix/store/dzp7d4k1d94s1x49p9171mvcsfyxr7bj-systemd-254.6/sbin', '_': '/nix/store/n12bykxwbkxr5fk3d8nfpnbpx0rs21j4-python3-3.11.8-env/bin/python3.11', 'PYTHONNOUSERSITE': 'true', 'SC_LOG_FORMAT': '%t - <%d> -- ', 'SC_LOG_LEVEL': 'Warning', 'ASAN_OPTIONS': 'detect_leaks=0'}
</pre>

`dnp3` does not work in this configuration (the protocol seems to be disabled even if it is enabled in the application layers), which I have fixed for now by disabling the rules for this protocol (2270000-2270004).

~~`suricata` is started with a specific interface, adding multiple interfaces might not work as expected. This still needs to be tested...~~ Tested it just now, and it's working.

During startup suricata shows two warnings:
```
Warning: Output_interface not supplied by user.  Falling back on default_output_interface "Console"
W: counters: stats are enabled but no loggers are active
```
Due to the fact that this is one of my first contributions I welcome any advice.
