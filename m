From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.101.0 -> 0.102.0
Date: Wed, 05 Feb 2025 20:51:29 +0000
Message-ID: <379627.c2637996582@nixpkgs.nixlore.dev>
In-Reply-To: <379627@nixpkgs.nixlore.dev>
References: <379627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379627#issuecomment-2637996582
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything looks fine other than tests breaking for `nushellPlugins.polars`

```
error: builder for '/nix/store/7s37a8i4wwm1cwkln6zl26i0l7dv9acy-nushell_plugin_polars-0.102.0.drv' failed with exit code 101;
       > failures:
       >
       > ---- dataframe::command::core::to_repr::test::test_examples stdout ----
       > Example: [[a b]; [2025-01-01 2] [2025-01-02 4]] | polars into-df | polars into-repr
       > Description: Shows dataframe in repr format
       > Result:  String {
       > -    val: "shape: (2, 2)\n┌─────────────────────┬─────┐\n│ a                   ┆ b   │\n│ ---                 ┆ --- │\n│ datetime[ns]        ┆ i64 │\n╞═════════════════════╪═════╡\n│ 2025-01-01 00:00:00 ┆ 2   │\n│ 2025-01-02 00:00:00 ┆ 4   │\n└─────────────────────┴─────┘",
       > +    val: "shape: (2, 2)\n┌─────┬─────┐\n│ a   ┆ b   │\n│ --- ┆ --- │\n│ dat ┆ i64 │\n│ eti ┆     │\n│ me[ ┆     │\n│ ns] ┆     │\n╞═════╪═════╡\n│ 202 ┆ 2   │\n│ 5-0 ┆     │\n│ 1-0 ┆     │\n│ 1   ┆     │\n│ 00: ┆     │\n│ 00: ┆     │\n│ 00  ┆     │\n│ 202 ┆ 4   │\n│ 5-0 ┆     │\n│ 1-0 ┆     │\n│ 2   ┆     │\n│ 00: ┆     │\n│ 00: ┆     │\n│ 00  ┆     │\n└─────┴─────┘",
       >      internal_span: Span {
       >          start: 9223372036854775807,
       >          end: 9223372036854775807,
       >      },
       >  }
       > Example: [[a b]; [2025-01-01 2] [2025-01-02 4]] | polars into-df | polars into-lazy | polars into-repr
       > Description: Shows lazy dataframe in repr format
       > Result:  String {
       > -    val: "shape: (2, 2)\n┌─────────────────────┬─────┐\n│ a                   ┆ b   │\n│ ---                 ┆ --- │\n│ datetime[ns]        ┆ i64 │\n╞═════════════════════╪═════╡\n│ 2025-01-01 00:00:00 ┆ 2   │\n│ 2025-01-02 00:00:00 ┆ 4   │\n└─────────────────────┴─────┘",
       > +    val: "shape: (2, 2)\n┌─────┬─────┐\n│ a   ┆ b   │\n│ --- ┆ --- │\n│ dat ┆ i64 │\n│ eti ┆     │\n│ me[ ┆     │\n│ ns] ┆     │\n╞═════╪═════╡\n│ 202 ┆ 2   │\n│ 5-0 ┆     │\n│ 1-0 ┆     │\n│ 1   ┆     │\n│ 00: ┆     │\n│ 00: ┆     │\n│ 00  ┆     │\n│ 202 ┆ 4   │\n│ 5-0 ┆     │\n│ 1-0 ┆     │\n│ 2   ┆     │\n│ 00: ┆     │\n│ 00: ┆     │\n│ 00  ┆     │\n└─────┴─────┘",
       >      internal_span: Span {
       >          start: 9223372036854775807,
       >          end: 9223372036854775807,
       >      },
       >  }
       > Error: GenericError { error: "Some examples failed. See the error output for details", msg: "", span: None, help: None, inner: [] }
       >
       >
       > failures:
       >     dataframe::command::core::to_repr::test::test_examples
       >
       > test result: FAILED. 141 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.18s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run 'nix log /nix/store/7s37a8i4wwm1cwkln6zl26i0l7dv9acy-nushell_plugin_polars-0.102.0.drv'.
error: 1 dependencies of derivation '/nix/store/70hmr9ygmr444l9wa7j9klfh33mjlp0b-review-shell.drv' failed to build
```

After replacing the `\n`s this is the expected vs actual output

```
       > -    val: "shape: (2, 2)
┌─────────────────────┬─────┐
│ a                   ┆ b   │
│ ---                 ┆ --- │
│ datetime[ns]        ┆ i64 │
╞═════════════════════╪═════╡
│ 2025-01-01 00:00:00 ┆ 2   │
│ 2025-01-02 00:00:00 ┆ 4   │
└─────────────────────┴─────┘",
       > +    val: "shape: (2, 2)
┌─────┬─────┐
│ a   ┆ b   │
│ --- ┆ --- │
│ dat ┆ i64 │
│ eti ┆     │
│ me[ ┆     │
│ ns] ┆     │
╞═════╪═════╡
│ 202 ┆ 2   │
│ 5-0 ┆     │
│ 1-0 ┆     │
│ 1   ┆     │
│ 00: ┆     │
│ 00: ┆     │
│ 00  ┆     │
│ 202 ┆ 4   │
│ 5-0 ┆     │
│ 1-0 ┆     │
│ 2   ┆     │
│ 00: ┆     │
│ 00: ┆     │
│ 00  ┆     │
└─────┴─────┘",
```

I tried running the tests directly from the nushell repo and the issue goes away if I make the terminal bigger, but it keeps happening in the nix build 🥲 I'm experimenting with the `LINES` and `COLUMNS` env vars but worst case we can skip those tests.
