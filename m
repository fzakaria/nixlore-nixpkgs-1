From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2024.9.0 -> 2024.9.2
Date: Thu, 12 Sep 2024 16:12:05 +0000
Message-ID: <341291.c2346714677@nixpkgs.nixlore.dev>
In-Reply-To: <341291@nixpkgs.nixlore.dev>
References: <341291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341291#issuecomment-2346714677
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on darwin, but at first glance, those look like real upstream problems with those tests which assume some unix stuff to default to linux?
```
failures:
---- tera::tests::test_render_with_custom_function_invocation_directory stdout ----
"/private/tmp"
thread 'tera::tests::test_render_with_custom_function_invocation_directory' panicked at src/tera.rs:287:9:
assertion `left == right` failed
  left: "/tmp"
 right: "/private/tmp"
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
---- tera::tests::test_render_with_custom_function_os_family_unix stdout ----
thread 'tera::tests::test_render_with_custom_function_os_family_unix' panicked at src/tera.rs:260:9:
assertion `left == right` failed
  left: "Linux"
 right: "Darwin"
```

Also seems like https://github.com/jdx/mise/pull/2569 can fix this problem.
