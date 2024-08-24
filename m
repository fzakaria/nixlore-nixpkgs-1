From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.46.1 -> 1.47.0
Date: Sat, 24 Aug 2024 15:39:44 +0000
Message-ID: <336919.c2308433990@nixpkgs.nixlore.dev>
In-Reply-To: <336919@nixpkgs.nixlore.dev>
References: <336919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336919#issuecomment-2308433990
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR! I've been meaning to look at the 1.47.0 update, but haven't had a chance yet.

I don't fully understand why it's failing, but I think I managed to "narrow it down" to go modules. When I add the following to the `cmakeFlags` the build succeeds.
```nix
(lib.cmakeBool "ENABLE_PLUGIN_GO" false)
```

I don't know if it's normal for Go builds in Nix, but I see a lot of `connection refused` for Go modules in the logs. Is it possible that `Cmake` doesn't use the pre-built Go modules and tries to download them during the build and that's why it fails?

Examples of such logs:
```
cmd/godplugin/main.go:22:2: github.com/jessevdk/go-flags@v1.6.1: Get "https://proxy.golang.org/github.com/jessevdk/go-flags/@v/v1.6.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:34113->[::1]:53: read: connection refused
logger/handler.go:10:2: github.com/lmittmann/tint@v1.0.5: Get "https://proxy.golang.org/github.com/lmittmann/tint/@v/v1.0.5.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:53330->[::1]:53: read: connection refused
logger/default.go:9:2: github.com/mattn/go-isatty@v0.0.20: Get "https://proxy.golang.org/github.com/mattn/go-isatty/@v/v0.0.20.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:52453->[::1]:53: read: connection refused
plugin/go.d/agent/confgroup/config.go:14:2: github.com/ilyam8/hashstructure@v1.1.0: Get "https://proxy.golang.org/github.com/ilyam8/hashstructure/@v/v1.1.0.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46704->[::1]:53: read: connection refused
...
```

Also, there's this in the logs
```
FAILED: go.d.plugin /build/source/build/go.d.plugin
```
