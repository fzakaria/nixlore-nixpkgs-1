From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2023.12.35 -> 2024.1.11 rebrand from rtx
Date: Sat, 06 Jan 2024 12:59:07 +0000
Message-ID: <279158.c1879675179@nixpkgs.nixlore.dev>
In-Reply-To: <279158@nixpkgs.nixlore.dev>
References: <279158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279158#issuecomment-1879675179
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently tests fail. Unrelated to the name change I think:
```bash
test cli::render_mangen::tests::test_render_mangen ... ok
test cli::run::tests::test_task_run ... error: test failed, to rerun pass `--bin mise`

Caused by:
  process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/mise-655ead5b1d3f3fff --test-threads=1 '--skip=cli::plugins::ls::tests::test_plugin_list_urls'` (exit status: 1)
```

I'll try to figure this out

Edit: it seems it works on darwin, huh...

Edit2: Fixed. One new path in patchShebangs was missing.
