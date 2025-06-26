From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-desktop/kwin: kwin crashing on login
Date: Thu, 26 Jun 2025 08:09:37 +0000
Message-ID: <420137.c3007590664@nixpkgs.nixlore.dev>
In-Reply-To: <420137@nixpkgs.nixlore.dev>
References: <420137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420137#issuecomment-3007590664
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output of `coredumpctl --since 2025-06-26 --all`

```bash
TIME                           PID  UID GID SIG     COREFILE EXE                                                                               SIZE
Thu 2025-06-26 09:16:39 CEST  3455 1000 100 SIGSEGV present  /nix/store/1m3w00l61djzx7gc4igsl3r5dmxs8vyx-kwin-6.4.1/bin/.kwin_wayland-wrapped  9.6M
Thu 2025-06-26 10:02:29 CEST 17450 1000 100 SIGTRAP present  /app/logseq/Logseq                                                               11.7M
Thu 2025-06-26 10:06:44 CEST  3466 1000 100 SIGSEGV present  /nix/store/1m3w00l61djzx7gc4igsl3r5dmxs8vyx-kwin-6.4.1/bin/.kwin_wayland-wrapped  8.6M

```

I found out, that this issue only appears on the first login. If I logout and relogin kwin does not crash and everything seems to work just fine.
