From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Tue, 09 Sep 2025 12:07:15 +0000
Message-ID: <358586.c3270404479@nixpkgs.nixlore.dev>
In-Reply-To: <358586@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#issuecomment-3270404479
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry about the late reply, i was at nixcon last week. the problem is with where `GOPROXY` is used:

the above snippet in your reply overrides the withPlugins' build environment variable, where all the dependencies are already fetched by xcaddy (check the with plugins implementation, we are overriding caddy's source with xcaddy's build env)

the correct place to do the override is at `(caddy.withPlugins { ... }).src).overrideAttrs (...)`. for example:

```console
$ nix build -L --impure --expr '
  ((import ./. {}).caddy.withPlugins {
    plugins = [ "github.com/mholt/caddy-webdav@v0.0.0-20241008162340-42168ba04c9d" ];
    hash = "sha256-ymuWQ6ic2MacS3JiGZ5Nu/wq2Iz53TOhxrylRIz3CQc=";
  }).overrideAttrs (prev: {
    src = prev.src.overrideAttrs (_: { env.GOPROXY = "sup"; });
  })
'
...
/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/bin/go mod init caddy
       > go: creating new go.mod: module caddy
       > go: to add module requirements and sums:
       >    go mod tidy
       > 2025/09/09 12:00:02 [INFO] Pinning versions
       > 2025/09/09 12:00:02 [INFO] exec (timeout=0s): /nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/bin/go get -v github.com/caddyserver/caddy/v2@v2.10.2
       > go: github.com/caddyserver/caddy/v2@v2.10.2: invalid proxy URL missing scheme: sup
       > 2025/09/09 12:00:02 [FATAL] exit status 1
...
```

shoud give you what you want
