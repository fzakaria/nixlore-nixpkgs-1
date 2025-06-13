From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scx.full: 1.0.12 -> 1.0.13
Date: Fri, 13 Jun 2025 13:06:04 +0000
Message-ID: <416262.c2970332644@nixpkgs.nixlore.dev>
In-Reply-To: <416262@nixpkgs.nixlore.dev>
References: <416262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416262#issuecomment-2970332644
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @JakeHillion an upstream dev.

And I noticed something else too, unrelated to the above issue.

```
❯  sudo ./result-bin/bin/scx_rusty
18:30:03 [INFO] Running scx_rusty (build ID: 1.0.13 x86_64-unknown-linux-gnu)
18:30:03 [INFO] NODE[00] mask= fff
18:30:03 [INFO]  DOM[00] mask= fff
18:30:03 [INFO] libbpf: struct_ops rusty: member priv not found in kernel, skipping it as it's so

18:30:03 [WARN] libbpf: map 'rusty': BPF skeleton version is old, skipping map auto-attachment...
```

I am seeing BPF skeleton version is old warning, even though we are fetching the same libbpf commit as upstream wants (as you can see in version.json) and building it with upstream's script.
https://github.com/sched-ext/scx/blob/f4f0e1804e40756507003ad395d0856e10789a72/meson.build#L141
