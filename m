From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnnoise-plugin: split outputs
Date: Thu, 15 May 2025 12:31:19 +0000
Message-ID: <407334.c2883651512@nixpkgs.nixlore.dev>
In-Reply-To: <407334@nixpkgs.nixlore.dev>
References: <407334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407334#issuecomment-2883651512
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks fine, but why? Afaict it doesn't save space

It does save space, if one only pulls in `rnnoise-plugin.lv2` or such. FWIW, it's a not-insignificant amount of space:
```console
❯ du -sh $(nix-build -A rnnoise-plugin)/lib/*
5,3M	/nix/store/baprfr1dk8rfc7qymw32i39w4lra1k86-rnnoise-plugin-1.10/lib/ladspa
17M	/nix/store/baprfr1dk8rfc7qymw32i39w4lra1k86-rnnoise-plugin-1.10/lib/lv2
17M	/nix/store/baprfr1dk8rfc7qymw32i39w4lra1k86-rnnoise-plugin-1.10/lib/lxvst
8,6M	/nix/store/baprfr1dk8rfc7qymw32i39w4lra1k86-rnnoise-plugin-1.10/lib/vst3
```

> just makes it slightly less obvious how to use it

What do you mean?  Using `rnnoise-plugin` (without specifying a specific output) continues to work as before.
