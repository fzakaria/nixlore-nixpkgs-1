From: "JakeHillion" <JakeHillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scx.full: 1.0.12 -> 1.0.13
Date: Fri, 13 Jun 2025 13:17:13 +0000
Message-ID: <416262.c2970369113@nixpkgs.nixlore.dev>
In-Reply-To: <416262@nixpkgs.nixlore.dev>
References: <416262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416262#issuecomment-2970369113
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @JakeHillion an upstream dev.
> 
> And I noticed something else too, unrelated to the above issue.
> 
> ```
> ❯  sudo ./result-bin/bin/scx_rusty
> 18:30:03 [INFO] Running scx_rusty (build ID: 1.0.13 x86_64-unknown-linux-gnu)
> 18:30:03 [INFO] NODE[00] mask= fff
> 18:30:03 [INFO]  DOM[00] mask= fff
> 18:30:03 [INFO] libbpf: struct_ops rusty: member priv not found in kernel, skipping it as it's so
> 
> 18:30:03 [WARN] libbpf: map 'rusty': BPF skeleton version is old, skipping map auto-attachment...
> ```
> 
> I am seeing BPF skeleton version is old warning, even though we are fetching the same libbpf commit as upstream wants (as you can see in version.json) and building it with upstream's script. https://github.com/sched-ext/scx/blob/f4f0e1804e40756507003ad395d0856e10789a72/meson.build#L141

Hey, thanks for the tag. I've been seeing this for a while on my dev machine too and haven't gotten to the bottom of it. I don't think it's a big deal other than being annoying, but will check with the other maintainers and get back to you.

RE scx_central, the cscheds generally have weaker maintenance than the rust scheds, but we can take a look. Could we get your `uname -r` along with it? It won't be fixed quickly though so it going in like this is fine.
