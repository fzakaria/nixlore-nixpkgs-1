From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Sat, 28 Jun 2025 14:27:42 +0000
Message-ID: <420675.c3015332188@nixpkgs.nixlore.dev>
In-Reply-To: <420675@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#issuecomment-3015332188
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run the load check under `postVersionCheck`, but it doesn't work for some reason (might have to do with the stuff the docs say about the binary needing to be "hermetic"):

```
Error: nu::shell::io::broken_pipe

  × I/O error
  ╰─▶   × PluginWrite could not flush

   ╭────
 1 │ crates/nu-plugin-core/src/interface/mod.rs:117:17
   · ────────────────────────┬────────────────────────
   ·                         ╰── Broken pipe
   ╰────
```

I'll leave it as a package test instead.
