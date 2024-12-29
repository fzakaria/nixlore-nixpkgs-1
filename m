From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackshades: 2.5.1 -> 2.5.2
Date: Sun, 29 Dec 2024 18:06:58 +0000
Message-ID: <268475.c2564801688@nixpkgs.nixlore.dev>
In-Reply-To: <268475@nixpkgs.nixlore.dev>
References: <268475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268475#issuecomment-2564801688
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's **`zig`** failing to build:

```
       last 25 log lines:
       >     note: referenced by compiler_rt.lib(compiler_rt.lib.obj):(.weak.__sinh.default._alloca)
       >     note: referenced by compiler_rt.lib(compiler_rt.lib.obj):(.weak.__sincosh.default._alloca)
       >     note: referenced by compiler_rt.lib(compiler_rt.lib.obj):(.weak.__sincosh.default._alloca)
       >     note: referenced by compiler_rt.lib(compiler_rt.lib.obj):(.weak.__sqrth.default._alloca)
       >     note: referenced by compiler_rt.lib(compiler_rt.lib.obj):(.weak.__tanh.default._alloca)
       >     note: referenced by compiler_rt.lib(compiler_rt.lib.obj):(.weak.__trunch.default._alloca)
       >
       > The following command exited with code 1:
       > /build/source/build/stage3/bin/zig test docgen_tmp/test_noreturn_from_exit.zig -target x86_64-windows --test-no-exec
       > ../doc/langref.html.in:5198:25: error: test failed
       >       {#target_windows#}
       >
       > Generating docgen examples [1872/5411] error: ParseError
       > /build/source/tools/docgen.zig:1864:17: 0x2a4b5f in exec (docgen)
       >                 return error.ChildExitError;
       >                 ^
       > /build/source/tools/docgen.zig:289:5: 0x2bff8e in parseError__anon_6755 (docgen)
       >     return error.ParseError;
       >     ^
       > /build/source/tools/docgen.zig:1585:29: 0x2b7ba6 in genHtml__anon_4818 (docgen)
       >                             return parseError(tokenizer, code.source_token, "test failed", .{});
       >                             ^
       > /build/source/tools/docgen.zig:106:5: 0x2c4268 in main (docgen)
       >     try genHtml(allocator, &tokenizer, &toc, buffered_writer.writer(), zig_exe, opt_zig_lib_dir, do_code_tests);
       >     ^
```

Can't really test this PR as long as zig is failing.
