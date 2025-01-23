From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Thu, 23 Jan 2025 03:57:07 +0000
Message-ID: <347792.c2608801490@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2608801490
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few other hard coded paths to be patched:

```
crates/muvm/src/server/bin/muvm-server.rs
39:            PathBuf::from("/bin/sleep"),
```

```
crates/muvm/src/guest/mount.rs
87:    for base in ["/usr/share/fex-emu", "/usr/local/share/fex-emu"] {
```

```
crates/muvm/src/monitor.rs
53:    let command = PathBuf::from("/sbin/sysctl");
```

And ideally, bind mount `/run/current-system`
