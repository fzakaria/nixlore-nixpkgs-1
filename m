From: "j-baker" <j-baker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libgit2
Date: Mon, 12 Feb 2024 12:07:19 +0000
Message-ID: <288064.c1938555591@nixpkgs.nixlore.dev>
In-Reply-To: <288064@nixpkgs.nixlore.dev>
References: <288064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288064#issuecomment-1938555591
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @supersandro2000 I'm observing this with

```
nix build nixpkgs#libgit2_1_5
```

```
error: build of '/nix/store/vp4075i9b5c4bw99bbyq9ry20v0wfc76-libgit2-1.5.1.drv' on 'ssh://builder@linux-builder' failed: builder for '/nix/store/vp4075i9b5c4bw99bbyq9ry20v0wfc76-libgit2-1.5.1.drv' failed with exit code 6;
       last 10 log lines:
       >   5) Failure:
       > network::url::parse::ipv6_implied_root_empty_port [/build/source/tests/libgit2/network/url/parse.c:376]
       >   Function call failed: (git_net_url_parse(&conndata, "http://[fe80::dcad:beff:fe00:0001]:"))
       >   error -12 - malformed URL 'http://[fe80::dcad:beff:fe00:0001]:'
       >
       >   6) Failure:
       > network::url::parse::ipv6_empty_port [/build/source/tests/libgit2/network/url/parse.c:440]
       >   Function call failed: (git_net_url_parse(&conndata, "http://[fe80::dcad:beff:fe00:0001]:/resource"))
       >   error -12 - malformed URL 'http://[fe80::dcad:beff:fe00:0001]:/resource'
       >
       For full logs, run 'nix-store -l /nix/store/vp4075i9b5c4bw99bbyq9ry20v0wfc76-libgit2-1.5.1.drv'.
error: builder for '/nix/store/vp4075i9b5c4bw99bbyq9ry20v0wfc76-libgit2-1.5.1.drv' failed with exit code 1;
       last 10 log lines:
       >   5) Failure:
       > network::url::parse::ipv6_implied_root_empty_port [/build/source/tests/libgit2/network/url/parse.c:376]
       >   Function call failed: (git_net_url_parse(&conndata, "http://[fe80::dcad:beff:fe00:0001]:"))
       >   error -12 - malformed URL 'http://[fe80::dcad:beff:fe00:0001]:'
       >
       >   6) Failure:
       > network::url::parse::ipv6_empty_port [/build/source/tests/libgit2/network/url/parse.c:440]
       >   Function call failed: (git_net_url_parse(&conndata, "http://[fe80::dcad:beff:fe00:0001]:/resource"))
       >   error -12 - malformed URL 'http://[fe80::dcad:beff:fe00:0001]:/resource'
       >
       For full logs, run 'nix log /nix/store/vp4075i9b5c4bw99bbyq9ry20v0wfc76-libgit2-1.5.1.drv'.
```
