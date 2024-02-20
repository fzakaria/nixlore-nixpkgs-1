From: "ckp95" <ckp95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.plotnine
Date: Tue, 20 Feb 2024 19:59:36 +0000
Message-ID: <290254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290254
X-GitHub-Login: ckp95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
nix-shell -p 'python311.withPackages(ps: with ps; [ plotnine ])'
```
### Build log

The full log is like 4000 lines long:

https://gist.github.com/ckp95/bf099c544d8e09d16218616d65e8e327

but the tldr is that the test suite runs as part of the build, and it fails:
```
Check whether the following modules can be imported: plotnine
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.6, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/plotnine-0.12.3
configfile: pyproject.toml
testpaths: tests
collected 235 items                                                            

tests/test_aes.py FF..                                                   [  1%]
tests/test_animation.py FFFF                                             [  3%]
tests/test_annotate.py ..                                                [  4%]
tests/test_annotation_stripes.py .........                               [  8%]
tests/test_binning.py .....                                              [ 10%]
tests/test_doctools.py ...                                               [ 11%]
tests/test_geom.py ...                                                   [ 12%]
tests/test_geom_abline.py FF.                                            [ 14%]
tests/test_geom_bar_col_histogram.py FFFFFF.                             [ 17%]
tests/test_geom_bin_2d.py FFF                                            [ 18%]
tests/test_geom_blank.py .                                               [ 18%]
tests/test_geom_boxplot.py ..FFF                                         [ 20%]
tests/test_geom_count.py FFF                                             [ 22%]
tests/test_geom_crossbar.py .                                            [ 22%]
tests/test_geom_density.py FFFFF                                         [ 24%]
tests/test_geom_density_2d.py FFF                                        [ 25%]
tests/test_geom_dotplot.py FFF.FFFFFF.                                   [ 30%]
tests/test_geom_errorbar_errorbarh.py F.                                 [ 31%]
tests/test_geom_freqpoly.py F                                            [ 31%]
tests/test_geom_hline.py F..                                             [ 33%]
tests/test_geom_linerange_pointrange.py FF                               [ 34%]
tests/test_geom_path_line_step.py FFF..F..F                              [ 37%]
tests/test_geom_point.py F.F.F.FF                                        [ 41%]
tests/test_geom_pointdensity.py FF                                       [ 42%]
tests/test_geom_polygon.py F.                                            [ 42%]
tests/test_geom_qq_qq_line.py FF                                         [ 43%]
tests/test_geom_quantile.py .                                            [ 44%]
tests/test_geom_raster.py FFFF                                           [ 45%]
tests/test_geom_rect_tile.py F.FFF.                                      [ 48%]
tests/test_geom_rug.py ..                                                [ 49%]
tests/test_geom_sina.py ssss                                             [ 51%]
tests/test_geom_spoke.py .F                                              [ 51%]
tests/test_geom_violin.py ...F.F....                                     [ 56%]
tests/test_geom_vline.py F..                                             [ 57%]
tests/test_ggplot_internals.py .........FF.........F..                   [ 67%]
tests/test_ggsave.py ...............                                     [ 73%]
tests/test_layers.py ..F...                                              [ 76%]
tests/test_lint_and_format.py FF                                         [ 77%]
tests/test_qplot.py F...F.FFF.F                                          [ 81%]
tests/test_save_as_pdf_pages.py ...s.F                                   [ 84%]
tests/test_scale_linetype.py FF                                          [ 85%]
tests/test_stat.py ..FF                                                  [ 86%]
tests/test_stat_calculate_methods.py F.                                  [ 87%]
tests/test_stat_ecdf.py FF                                               [ 88%]
tests/test_stat_ellipse.py F..                                           [ 89%]
tests/test_stat_function.py FF.                                          [ 91%]
tests/test_stat_hull.py .                                                [ 91%]
tests/test_stat_summary.py ..F.....                                      [ 94%]
tests/test_stat_summary_bin.py FF                                        [ 95%]
tests/test_utils.py .........                                            [ 99%]
tests/test_watermark.py F                                                [100%]
```
### Additional context

Same thing happens for Python 3.10

### Notify maintainers

@mweinelt @onny @gmacon @fabaff

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info
copying path '/nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.19-2-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.1`
 - nixpkgs: `/home/cameron/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290254
