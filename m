From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qemu
Date: Thu, 27 Feb 2025 07:09:32 +0000
Message-ID: <385407.c2687090401@nixpkgs.nixlore.dev>
In-Reply-To: <385407@nixpkgs.nixlore.dev>
References: <385407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385407#issuecomment-2687090401
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream re-released tarball with `rust` crates removed from it. Only file removals. No additions:

```diff
$ diff -uraN qemu-9.2.1-before/ qemu-9.2.1-after/ | diffstat
diff: qemu-9.2.1-before/roms/edk2/EmulatorPkg/Unix/Host/X11IncludeHack: No such file or directory
diff: qemu-9.2.1-after/roms/edk2/EmulatorPkg/Unix/Host/X11IncludeHack: No such file or directory
 arbitrary-int-1.2.7/.cargo_vcs_info.json                         |    6
 arbitrary-int-1.2.7/.github/workflows/test-const.yml             |   19
 arbitrary-int-1.2.7/.github/workflows/test-debug.yml             |   18
 arbitrary-int-1.2.7/.github/workflows/test-num-traits.yml        |   18
 arbitrary-int-1.2.7/.github/workflows/test-release.yml           |   18
 arbitrary-int-1.2.7/.github/workflows/test-serde.yml             |   19
 arbitrary-int-1.2.7/.github/workflows/test-step.yml              |   19
 arbitrary-int-1.2.7/.gitignore                                   |    3
 arbitrary-int-1.2.7/CHANGELOG.md                                 |   47 -
 arbitrary-int-1.2.7/Cargo.toml                                   |   54 -
 arbitrary-int-1.2.7/Cargo.toml.orig                              |   36
 arbitrary-int-1.2.7/LICENSE.txt                                  |   21
 arbitrary-int-1.2.7/README.md                                    |   72 -
 arbitrary-int-1.2.7/meson.build                                  |   20
 arbitrary-int-1.2.7/src/lib.rs                                   | 1489 ----------------------------------------
 arbitrary-int-1.2.7/tests/tests.rs                               | 1913 ---------------------------------------------------
 bilge-0.2.0/.cargo_vcs_info.json                                 |    6
 bilge-0.2.0/Cargo.lock                                           |  286 -------
 bilge-0.2.0/Cargo.toml                                           |   69 -
 bilge-0.2.0/Cargo.toml.orig                                      |   74 --
 bilge-0.2.0/LICENSE-APACHE                                       |  176 ----
 bilge-0.2.0/LICENSE-MIT                                          |   17
 bilge-0.2.0/README.md                                            |  327 --------
 bilge-0.2.0/meson.build                                          |   30
 bilge-0.2.0/src/lib.rs                                           |   80 --
 bilge-impl-0.2.0/.cargo_vcs_info.json                            |    6
 bilge-impl-0.2.0/Cargo.toml                                      |   54 -
 bilge-impl-0.2.0/Cargo.toml.orig                                 |   29
 bilge-impl-0.2.0/README.md                                       |  327 --------
 bilge-impl-0.2.0/meson.build                                     |   46 -
 bilge-impl-0.2.0/src/bitsize.rs                                  |  187 -----
 bilge-impl-0.2.0/src/bitsize/split.rs                            |  185 -----
 bilge-impl-0.2.0/src/bitsize_internal.rs                         |  235 ------
 bilge-impl-0.2.0/src/bitsize_internal/struct_gen.rs              |  402 ----------
 bilge-impl-0.2.0/src/debug_bits.rs                               |   55 -
 bilge-impl-0.2.0/src/default_bits.rs                             |   92 --
 bilge-impl-0.2.0/src/fmt_bits.rs                                 |  112 ---
 bilge-impl-0.2.0/src/from_bits.rs                                |  195 -----
 bilge-impl-0.2.0/src/lib.rs                                      |   76 --
 bilge-impl-0.2.0/src/shared.rs                                   |  196 -----
 bilge-impl-0.2.0/src/shared/discriminant_assigner.rs             |   56 -
 bilge-impl-0.2.0/src/shared/fallback.rs                          |   92 --
 bilge-impl-0.2.0/src/shared/util.rs                              |   91 --
 bilge-impl-0.2.0/src/try_from_bits.rs                            |  143 ---
 either-1.12.0/.cargo_vcs_info.json                               |    6
 either-1.12.0/.github/workflows/ci.yml                           |   92 --
 either-1.12.0/.gitignore                                         |    2
 either-1.12.0/Cargo.toml                                         |   54 -
 either-1.12.0/Cargo.toml.orig                                    |   38 -
 either-1.12.0/LICENSE-APACHE                                     |  201 -----
 either-1.12.0/LICENSE-MIT                                        |   25
 either-1.12.0/README-crates.io.md                                |   10
 either-1.12.0/README.rst                                         |  185 -----
 either-1.12.0/meson.build                                        |   25
 either-1.12.0/src/into_either.rs                                 |   64 -
 either-1.12.0/src/iterator.rs                                    |  315 --------
 either-1.12.0/src/lib.rs                                         | 1519 -----------------------------------------
 either-1.12.0/src/serde_untagged.rs                              |   69 -
 either-1.12.0/src/serde_untagged_optional.rs                     |   74 --
 itertools-0.11.0/.cargo_vcs_info.json                            |    6
 itertools-0.11.0/.github/dependabot.yml                          |    6
 itertools-0.11.0/.github/workflows/ci.yml                        |   57 -
 itertools-0.11.0/.gitignore                                      |    2
 itertools-0.11.0/.rustfmt.toml                                   |    3
 itertools-0.11.0/CHANGELOG.md                                    |  409 -----------
 itertools-0.11.0/Cargo.lock                                      |  681 ------------------
 itertools-0.11.0/Cargo.toml                                      |  101 --
 itertools-0.11.0/Cargo.toml.orig                                 |   73 -
 itertools-0.11.0/LICENSE-APACHE                                  |  201 -----
 itertools-0.11.0/LICENSE-MIT                                     |   25
 itertools-0.11.0/README.md                                       |   44 -
 itertools-0.11.0/benches/bench1.rs                               |  877 -----------------------
 itertools-0.11.0/benches/combinations.rs                         |  125 ---
 itertools-0.11.0/benches/combinations_with_replacement.rs        |   40 -
 itertools-0.11.0/benches/extra/mod.rs                            |    2
 itertools-0.11.0/benches/extra/zipslices.rs                      |  188 -----
 itertools-0.11.0/benches/fold_specialization.rs                  |   73 -
 itertools-0.11.0/benches/powerset.rs                             |   44 -
 itertools-0.11.0/benches/tree_fold1.rs                           |  144 ---
 itertools-0.11.0/benches/tuple_combinations.rs                   |  113 ---
 itertools-0.11.0/benches/tuples.rs                               |  213 -----
 itertools-0.11.0/examples/iris.data                              |  150 ----
 itertools-0.11.0/examples/iris.rs                                |  137 ---
 itertools-0.11.0/meson.build                                     |   31
 itertools-0.11.0/src/adaptors/coalesce.rs                        |  235 ------
 itertools-0.11.0/src/adaptors/map.rs                             |  124 ---
 itertools-0.11.0/src/adaptors/mod.rs                             | 1151 -------------------------------
 itertools-0.11.0/src/adaptors/multi_product.rs                   |  230 ------
 itertools-0.11.0/src/combinations.rs                             |  128 ---
 itertools-0.11.0/src/combinations_with_replacement.rs            |  109 --
 itertools-0.11.0/src/concat_impl.rs                              |   23
 itertools-0.11.0/src/cons_tuples_impl.rs                         |   64 -
 itertools-0.11.0/src/diff.rs                                     |   61 -
 itertools-0.11.0/src/duplicates_impl.rs                          |  216 -----
 itertools-0.11.0/src/either_or_both.rs                           |  495 -------------
 itertools-0.11.0/src/exactly_one_err.rs                          |  110 --
 itertools-0.11.0/src/extrema_set.rs                              |   48 -
 itertools-0.11.0/src/flatten_ok.rs                               |  165 ----
 itertools-0.11.0/src/format.rs                                   |  168 ----
 itertools-0.11.0/src/free.rs                                     |  286 -------
 itertools-0.11.0/src/group_map.rs                                |   32
 itertools-0.11.0/src/groupbylazy.rs                              |  579 ---------------
 itertools-0.11.0/src/grouping_map.rs                             |  535 --------------
 itertools-0.11.0/src/impl_macros.rs                              |   29
 itertools-0.11.0/src/intersperse.rs                              |  118 ---
 itertools-0.11.0/src/k_smallest.rs                               |   20
 itertools-0.11.0/src/kmerge_impl.rs                              |  227 ------
 itertools-0.11.0/src/lazy_buffer.rs                              |   63 -
 itertools-0.11.0/src/lib.rs                                      | 3967 -----------------------------------------------------------------------------------------------------------
 itertools-0.11.0/src/merge_join.rs                               |  220 -----
 itertools-0.11.0/src/minmax.rs                                   |  115 ---
 itertools-0.11.0/src/multipeek_impl.rs                           |  101 --
 itertools-0.11.0/src/pad_tail.rs                                 |   96 --
 itertools-0.11.0/src/peek_nth.rs                                 |  102 --
 itertools-0.11.0/src/peeking_take_while.rs                       |  177 ----
 itertools-0.11.0/src/permutations.rs                             |  277 -------
 itertools-0.11.0/src/powerset.rs                                 |   90 --
 itertools-0.11.0/src/process_results_impl.rs                     |   68 -
 itertools-0.11.0/src/put_back_n_impl.rs                          |   61 -
 itertools-0.11.0/src/rciter_impl.rs                              |   99 --
 itertools-0.11.0/src/repeatn.rs                                  |   59 -
 itertools-0.11.0/src/size_hint.rs                                |  119 ---
 itertools-0.11.0/src/sources.rs                                  |  183 ----
 itertools-0.11.0/src/take_while_inclusive.rs                     |   68 -
 itertools-0.11.0/src/tee.rs                                      |   78 --
 itertools-0.11.0/src/tuple_impl.rs                               |  331 --------
 itertools-0.11.0/src/unique_impl.rs                              |  179 ----
 itertools-0.11.0/src/unziptuple.rs                               |   80 --
 itertools-0.11.0/src/with_position.rs                            |   88 --
 itertools-0.11.0/src/zip_eq_impl.rs                              |   60 -
 itertools-0.11.0/src/zip_longest.rs                              |   83 --
 itertools-0.11.0/src/ziptuple.rs                                 |  138 ---
 itertools-0.11.0/tests/adaptors_no_collect.rs                    |   46 -
 itertools-0.11.0/tests/flatten_ok.rs                             |   76 --
 itertools-0.11.0/tests/macros_hygiene.rs                         |   13
 itertools-0.11.0/tests/merge_join.rs                             |  108 --
 itertools-0.11.0/tests/peeking_take_while.rs                     |   69 -
 itertools-0.11.0/tests/quick.rs                                  | 1849 --------------------------------------------------
 itertools-0.11.0/tests/specializations.rs                        |  153 ----
 itertools-0.11.0/tests/test_core.rs                              |  317 --------
 itertools-0.11.0/tests/test_std.rs                               | 1184 --------------------------------
 itertools-0.11.0/tests/tuples.rs                                 |   86 --
 itertools-0.11.0/tests/zip.rs                                    |   77 --
 proc-macro-error-1.0.4/.cargo_vcs_info.json                      |    5
 proc-macro-error-1.0.4/.gitignore                                |    4
 proc-macro-error-1.0.4/.gitlab-ci.yml                            |   53 -
 proc-macro-error-1.0.4/.travis.yml                               |   19
 proc-macro-error-1.0.4/CHANGELOG.md                              |  162 ----
 proc-macro-error-1.0.4/Cargo.toml                                |   56 -
 proc-macro-error-1.0.4/Cargo.toml.orig                           |   44 -
 proc-macro-error-1.0.4/LICENSE-APACHE                            |  201 -----
 proc-macro-error-1.0.4/LICENSE-MIT                               |   21
 proc-macro-error-1.0.4/README.md                                 |  258 ------
 proc-macro-error-1.0.4/build.rs                                  |   11
 proc-macro-error-1.0.4/meson.build                               |   41 -
 proc-macro-error-1.0.4/src/diagnostic.rs                         |  349 ---------
 proc-macro-error-1.0.4/src/dummy.rs                              |  150 ----
 proc-macro-error-1.0.4/src/imp/delegate.rs                       |   69 -
 proc-macro-error-1.0.4/src/imp/fallback.rs                       |   30
 proc-macro-error-1.0.4/src/lib.rs                                |  560 ---------------
 proc-macro-error-1.0.4/src/macros.rs                             |  288 -------
 proc-macro-error-1.0.4/src/sealed.rs                             |    3
 proc-macro-error-1.0.4/tests/macro-errors.rs                     |    8
 proc-macro-error-1.0.4/tests/ok.rs                               |   10
 proc-macro-error-1.0.4/tests/runtime-errors.rs                   |   13
 proc-macro-error-1.0.4/tests/ui/abort.rs                         |   11
 proc-macro-error-1.0.4/tests/ui/abort.stderr                     |   48 -
 proc-macro-error-1.0.4/tests/ui/append_dummy.rs                  |   13
 proc-macro-error-1.0.4/tests/ui/append_dummy.stderr              |    5
 proc-macro-error-1.0.4/tests/ui/children_messages.rs             |    6
 proc-macro-error-1.0.4/tests/ui/children_messages.stderr         |   23
 proc-macro-error-1.0.4/tests/ui/dummy.rs                         |   13
 proc-macro-error-1.0.4/tests/ui/dummy.stderr                     |    5
 proc-macro-error-1.0.4/tests/ui/emit.rs                          |    7
 proc-macro-error-1.0.4/tests/ui/emit.stderr                      |   48 -
 proc-macro-error-1.0.4/tests/ui/explicit_span_range.rs           |    6
 proc-macro-error-1.0.4/tests/ui/explicit_span_range.stderr       |    5
 proc-macro-error-1.0.4/tests/ui/misuse.rs                        |   11
 proc-macro-error-1.0.4/tests/ui/misuse.stderr                    |   13
 proc-macro-error-1.0.4/tests/ui/multiple_tokens.rs               |    6
 proc-macro-error-1.0.4/tests/ui/multiple_tokens.stderr           |    5
 proc-macro-error-1.0.4/tests/ui/not_proc_macro.rs                |    4
 proc-macro-error-1.0.4/tests/ui/not_proc_macro.stderr            |   10
 proc-macro-error-1.0.4/tests/ui/option_ext.rs                    |    6
 proc-macro-error-1.0.4/tests/ui/option_ext.stderr                |    7
 proc-macro-error-1.0.4/tests/ui/proc_macro_hack.rs               |   10
 proc-macro-error-1.0.4/tests/ui/proc_macro_hack.stderr           |   26
 proc-macro-error-1.0.4/tests/ui/result_ext.rs                    |    7
 proc-macro-error-1.0.4/tests/ui/result_ext.stderr                |   11
 proc-macro-error-1.0.4/tests/ui/to_tokens_span.rs                |    6
 proc-macro-error-1.0.4/tests/ui/to_tokens_span.stderr            |   11
 proc-macro-error-1.0.4/tests/ui/unknown_setting.rs               |    4
 proc-macro-error-1.0.4/tests/ui/unknown_setting.stderr           |    5
 proc-macro-error-1.0.4/tests/ui/unrelated_panic.rs               |    6
 proc-macro-error-1.0.4/tests/ui/unrelated_panic.stderr           |    7
 proc-macro-error-attr-1.0.4/.cargo_vcs_info.json                 |    5
 proc-macro-error-attr-1.0.4/.gitignore                           |    4
 proc-macro-error-attr-1.0.4/Cargo.toml                           |   33
 proc-macro-error-attr-1.0.4/Cargo.toml.orig                      |   23
 proc-macro-error-attr-1.0.4/LICENSE-APACHE                       |  201 -----
 proc-macro-error-attr-1.0.4/LICENSE-MIT                          |   21
 proc-macro-error-attr-1.0.4/build.rs                             |    5
 proc-macro-error-attr-1.0.4/meson.build                          |   33
 proc-macro-error-attr-1.0.4/src/lib.rs                           |  121 ---
 proc-macro-error-attr-1.0.4/src/parse.rs                         |   89 --
 proc-macro-error-attr-1.0.4/src/settings.rs                      |   72 -
 proc-macro2-1.0.84/.cargo_vcs_info.json                          |    6
 proc-macro2-1.0.84/.github/FUNDING.yml                           |    1
 proc-macro2-1.0.84/.github/workflows/ci.yml                      |  220 -----
 proc-macro2-1.0.84/.gitignore                                    |    3
 proc-macro2-1.0.84/Cargo.toml                                    |  104 --
 proc-macro2-1.0.84/Cargo.toml.orig                               |   62 -
 proc-macro2-1.0.84/LICENSE-APACHE                                |  176 ----
 proc-macro2-1.0.84/LICENSE-MIT                                   |   23
 proc-macro2-1.0.84/README.md                                     |   94 --
 proc-macro2-1.0.84/build.rs                                      |  227 ------
 proc-macro2-1.0.84/build/probe.rs                                |   25
 proc-macro2-1.0.84/meson.build                                   |   34
 proc-macro2-1.0.84/rust-toolchain.toml                           |    2
 proc-macro2-1.0.84/src/detection.rs                              |   75 --
 proc-macro2-1.0.84/src/extra.rs                                  |  151 ----
 proc-macro2-1.0.84/src/fallback.rs                               | 1226 ---------------------------------
 proc-macro2-1.0.84/src/lib.rs                                    | 1369 -------------------------------------
 proc-macro2-1.0.84/src/location.rs                               |   29
 proc-macro2-1.0.84/src/marker.rs                                 |   17
 proc-macro2-1.0.84/src/parse.rs                                  |  996 ---------------------------
 proc-macro2-1.0.84/src/rcvec.rs                                  |  145 ---
 proc-macro2-1.0.84/src/wrapper.rs                                |  993 --------------------------
 proc-macro2-1.0.84/tests/comments.rs                             |  105 --
 proc-macro2-1.0.84/tests/features.rs                             |    8
 proc-macro2-1.0.84/tests/marker.rs                               |  100 --
 proc-macro2-1.0.84/tests/test.rs                                 |  905 ------------------------
 proc-macro2-1.0.84/tests/test_fmt.rs                             |   28
 proc-macro2-1.0.84/tests/test_size.rs                            |   73 -
 quote-1.0.36/.cargo_vcs_info.json                                |    6
 quote-1.0.36/.github/FUNDING.yml                                 |    1
 quote-1.0.36/.github/workflows/ci.yml                            |  104 --
 quote-1.0.36/.gitignore                                          |    2
 quote-1.0.36/Cargo.toml                                          |   50 -
 quote-1.0.36/Cargo.toml.orig                                     |   36
 quote-1.0.36/LICENSE-APACHE                                      |  176 ----
 quote-1.0.36/LICENSE-MIT                                         |   23
 quote-1.0.36/README.md                                           |  272 -------
 quote-1.0.36/meson.build                                         |   30
 quote-1.0.36/rust-toolchain.toml                                 |    2
 quote-1.0.36/src/ext.rs                                          |  110 --
 quote-1.0.36/src/format.rs                                       |  168 ----
 quote-1.0.36/src/ident_fragment.rs                               |   88 --
 quote-1.0.36/src/lib.rs                                          | 1464 ---------------------------------------
 quote-1.0.36/src/runtime.rs                                      |  530 --------------
 quote-1.0.36/src/spanned.rs                                      |   50 -
 quote-1.0.36/src/to_tokens.rs                                    |  209 -----
 quote-1.0.36/tests/compiletest.rs                                |    7
 quote-1.0.36/tests/test.rs                                       |  549 --------------
 quote-1.0.36/tests/ui/does-not-have-iter-interpolated-dup.rs     |    9
 quote-1.0.36/tests/ui/does-not-have-iter-interpolated-dup.stderr |   11
 quote-1.0.36/tests/ui/does-not-have-iter-interpolated.rs         |    9
 quote-1.0.36/tests/ui/does-not-have-iter-interpolated.stderr     |   11
 quote-1.0.36/tests/ui/does-not-have-iter-separated.rs            |    5
 quote-1.0.36/tests/ui/does-not-have-iter-separated.stderr        |   10
 quote-1.0.36/tests/ui/does-not-have-iter.rs                      |    5
 quote-1.0.36/tests/ui/does-not-have-iter.stderr                  |   10
 quote-1.0.36/tests/ui/not-quotable.rs                            |    7
 quote-1.0.36/tests/ui/not-quotable.stderr                        |   20
 quote-1.0.36/tests/ui/not-repeatable.rs                          |    8
 quote-1.0.36/tests/ui/not-repeatable.stderr                      |   34
 quote-1.0.36/tests/ui/wrong-type-span.rs                         |    7
 quote-1.0.36/tests/ui/wrong-type-span.stderr                     |   10
 syn-2.0.66/.cargo_vcs_info.json                                  |    6
 syn-2.0.66/Cargo.toml                                            |  260 -------
 syn-2.0.66/Cargo.toml.orig                                       |   88 --
 syn-2.0.66/LICENSE-APACHE                                        |  176 ----
 syn-2.0.66/LICENSE-MIT                                           |   23
 syn-2.0.66/README.md                                             |  284 -------
 syn-2.0.66/benches/file.rs                                       |   57 -
 syn-2.0.66/benches/rust.rs                                       |  182 ----
 syn-2.0.66/meson.build                                           |   42 -
 syn-2.0.66/src/attr.rs                                           |  793 ---------------------
 syn-2.0.66/src/bigint.rs                                         |   66 -
 syn-2.0.66/src/buffer.rs                                         |  434 -----------
 syn-2.0.66/src/classify.rs                                       |  377 ----------
 syn-2.0.66/src/custom_keyword.rs                                 |  260 -------
 syn-2.0.66/src/custom_punctuation.rs                             |  304 --------
 syn-2.0.66/src/data.rs                                           |  423 -----------
 syn-2.0.66/src/derive.rs                                         |  259 -------
 syn-2.0.66/src/discouraged.rs                                    |  225 ------
 syn-2.0.66/src/drops.rs                                          |   58 -
 syn-2.0.66/src/error.rs                                          |  467 ------------
 syn-2.0.66/src/export.rs                                         |   73 -
 syn-2.0.66/src/expr.rs                                           | 3960 -----------------------------------------------------------------------------------------------------------
 syn-2.0.66/src/ext.rs                                            |  136 ---
 syn-2.0.66/src/file.rs                                           |  130 ---
 syn-2.0.66/src/fixup.rs                                          |  218 -----
 syn-2.0.66/src/gen/clone.rs                                      | 2209 -----------------------------------------------------------
 syn-2.0.66/src/gen/debug.rs                                      | 3160 -------------------------------------------------------------------------------------
 syn-2.0.66/src/gen/eq.rs                                         | 2242 ------------------------------------------------------------
 syn-2.0.66/src/gen/fold.rs                                       | 3779 ------------------------------------------------------------------------------------------------------
 syn-2.0.66/src/gen/hash.rs                                       | 2807 ----------------------------------------------------------------------------
 syn-2.0.66/src/gen/visit.rs                                      | 3858 --------------------------------------------------------------------------------------------------------
 syn-2.0.66/src/gen/visit_mut.rs                                  | 3855 --------------------------------------------------------------------------------------------------------
 syn-2.0.66/src/generics.rs                                       | 1286 ----------------------------------
 syn-2.0.66/src/group.rs                                          |  291 -------
 syn-2.0.66/src/ident.rs                                          |  108 --
 syn-2.0.66/src/item.rs                                           | 3441 ---------------------------------------------------------------------------------------------
 syn-2.0.66/src/lib.rs                                            | 1019 ---------------------------
 syn-2.0.66/src/lifetime.rs                                       |  156 ----
 syn-2.0.66/src/lit.rs                                            | 1830 -------------------------------------------------
 syn-2.0.66/src/lookahead.rs                                      |  169 ----
 syn-2.0.66/src/mac.rs                                            |  223 ------
 syn-2.0.66/src/macros.rs                                         |  166 ----
 syn-2.0.66/src/meta.rs                                           |  427 -----------
 syn-2.0.66/src/op.rs                                             |  219 -----
 syn-2.0.66/src/parse.rs                                          | 1397 -------------------------------------
 syn-2.0.66/src/parse_macro_input.rs                              |  128 ---
 syn-2.0.66/src/parse_quote.rs                                    |  210 -----
 syn-2.0.66/src/pat.rs                                            |  953 -------------------------
 syn-2.0.66/src/path.rs                                           |  886 ------------------------
 syn-2.0.66/src/precedence.rs                                     |  163 ----
 syn-2.0.66/src/print.rs                                          |   16
 syn-2.0.66/src/punctuated.rs                                     | 1132 ------------------------------
 syn-2.0.66/src/restriction.rs                                    |  176 ----
 syn-2.0.66/src/sealed.rs                                         |    4
 syn-2.0.66/src/span.rs                                           |   63 -
 syn-2.0.66/src/spanned.rs                                        |  118 ---
 syn-2.0.66/src/stmt.rs                                           |  481 -------------
 syn-2.0.66/src/thread.rs                                         |   60 -
 syn-2.0.66/src/token.rs                                          | 1138 ------------------------------
 syn-2.0.66/src/tt.rs                                             |  107 --
 syn-2.0.66/src/ty.rs                                             | 1216 --------------------------------
 syn-2.0.66/src/verbatim.rs                                       |   33
 syn-2.0.66/src/whitespace.rs                                     |   65 -
 syn-2.0.66/tests/common/eq.rs                                    |  900 ------------------------
 syn-2.0.66/tests/common/mod.rs                                   |   28
 syn-2.0.66/tests/common/parse.rs                                 |   49 -
 syn-2.0.66/tests/debug/gen.rs                                    | 5163 --------------------------------------------------------------------------------------------------------------------------------------------
 syn-2.0.66/tests/debug/mod.rs                                    |  147 ---
 syn-2.0.66/tests/macros/mod.rs                                   |   93 --
 syn-2.0.66/tests/regression.rs                                   |    5
 syn-2.0.66/tests/regression/issue1108.rs                         |    5
 syn-2.0.66/tests/regression/issue1235.rs                         |   32
 syn-2.0.66/tests/repo/mod.rs                                     |  461 ------------
 syn-2.0.66/tests/repo/progress.rs                                |   37 -
 syn-2.0.66/tests/test_asyncness.rs                               |   43 -
 syn-2.0.66/tests/test_attribute.rs                               |  225 ------
 syn-2.0.66/tests/test_derive_input.rs                            |  781 ---------------------
 syn-2.0.66/tests/test_expr.rs                                    |  692 ------------------
 syn-2.0.66/tests/test_generics.rs                                |  282 -------
 syn-2.0.66/tests/test_grouping.rs                                |   53 -
 syn-2.0.66/tests/test_ident.rs                                   |   87 --
 syn-2.0.66/tests/test_item.rs                                    |  332 ---------
 syn-2.0.66/tests/test_iterators.rs                               |   70 -
 syn-2.0.66/tests/test_lit.rs                                     |  331 --------
 syn-2.0.66/tests/test_meta.rs                                    |  154 ----
 syn-2.0.66/tests/test_parse_buffer.rs                            |  103 --
 syn-2.0.66/tests/test_parse_quote.rs                             |  166 ----
 syn-2.0.66/tests/test_parse_stream.rs                            |  187 -----
 syn-2.0.66/tests/test_pat.rs                                     |  152 ----
 syn-2.0.66/tests/test_path.rs                                    |  130 ---
 syn-2.0.66/tests/test_precedence.rs                              |  537 --------------
 syn-2.0.66/tests/test_receiver.rs                                |  321 --------
 syn-2.0.66/tests/test_round_trip.rs                              |  253 ------
 syn-2.0.66/tests/test_shebang.rs                                 |   67 -
 syn-2.0.66/tests/test_size.rs                                    |   36
 syn-2.0.66/tests/test_stmt.rs                                    |  322 --------
 syn-2.0.66/tests/test_token_trees.rs                             |   32
 syn-2.0.66/tests/test_ty.rs                                      |  397 ----------
 syn-2.0.66/tests/test_visibility.rs                              |  185 -----
 syn-2.0.66/tests/zzz_stable.rs                                   |   33
 368 files changed, 106193 deletions(-)
```
