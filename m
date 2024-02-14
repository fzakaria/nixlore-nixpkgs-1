From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Wed, 14 Feb 2024 00:02:28 +0000
Message-ID: <287236.c1942876994@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-1942876994
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This polkit rule is required when running netbird daemon as unprivileged user with systemd-resolved as dns:
```js
      polkit.addRule(function(action, subject) {
        if((action.id == "org.freedesktop.resolve1.set-dns-servers" ||
            action.id == "org.freedesktop.resolve1.set-domains") &&
           subject.user == "netbird") {
          return polkit.Result.YES;
        }
      })
```
Without this rule, netbird is failing to reconfigure DNS records, and DNS doesn't work.

I also have patched netbird bpf programs in my setup, because netbird uses bpf_trace_printk, which is a privileged system call (Because it might slow down the system), without this patch, bpf program is failing to load, and netbird fallbacks to userspace wireguard implementation.
