From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-loki,promtail: 2.9.6 -> 3.0.0
Date: Tue, 09 Apr 2024 19:15:18 +0000
Message-ID: <302709.r1989981779@nixpkgs.nixlore.dev>
In-Reply-To: <302709@nixpkgs.nixlore.dev>
References: <302709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302709#pullrequestreview-1989981779
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream made changes to the ldflag prefix responsible for versioning.

See https://github.com/grafana/loki/commit/b4f7181c7aa9484e66976e8a933111a9b85ea8c2

The version details we provide are no longer getting picked up.

```bash
❯ git describe --abbrev=40
24.05-pre-56881-g21171e93e9aefd1baceae89ef6faa76a42d90652

❯ result/bin/loki --version
loki, version  (branch: , revision: unknown)
  build user:       
  build date:       
  go version:       go1.22.1
  platform:         linux/amd64
  tags:             promtail_journal_enabled
```

Do not merge as is.

I'll redo the commit and will also add a version test.
