From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polyfill.io / bootcdn.net / bootcss.com / ... usages tracking
Date: Sat, 29 Jun 2024 13:55:36 +0000
Message-ID: <323379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323379
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

On June 25 an ongoing supply chain attack via resources served by `cdn.polyfill.io` was exposed: https://sansec.io/research/polyfill-supply-chain-attack

Yesterday more domains used by the same actor have been identified.
Currently (2024-06-29), Namecheap has put on hold the `polyfill.io` domain but the other domains are still active.

Some usages of resources served by these domains have been spotted early by the nixpkgs community by looking at the content of their `/nix/store`:
* `pandoc` (`[3.1.1; 3.1.12.3[`) #322743
* `doxygen` (`[1.9.2; 1.10.0[`, NixOS 23.11 only) #323233


In order to have a better cartography I checked the free/non broken/non insecure x86_64 packages we have in the cache for NixOS unstable b2852eb9365c6de48ffb0dc2c9562591f652242a (thanks to delroth grep-nixos-cache tool :green_heart: ). I looked for the same domains currently blocked by [uBlock Origin](https://github.com/uBlockOrigin/uAssets/blob/dad34ba26a3c76c7eaa933a1358ccd38bd27c157/filters/badware.txt#L4167-L4184).

Raw results here: https://gist.github.com/LeSuisse/05b5e3f3bf72d43f4e433778dfab486b

# Triage

I'm creating this issue to keep a public trace of the triaging work and remediation for impacted nixpkgs packages.

## Impacted

* [x] `emacsPackages.org-xlatex`: [used in a template](https://github.com/ksqsf/org-xlatex/blob/f3cac5ea904e78ae2b47723fdce96e8e87edbe7c/org-xlatex.html#L16)
   - Upstream: https://github.com/ksqsf/org-xlatex/pull/3
   - unstable: #325686
   - 24.05: #325712
* [x] `leo-editor`, plugin `viewrendered3`: used in templates [[0]](https://github.com/leo-editor/leo-editor/blob/d8ffe6a719c26d1a554cd19be1b99692f11171ef/leo/plugins/viewrendered3.py#L1092 ) [[1]](https://github.com/leo-editor/leo-editor/blob/d8ffe6a719c26d1a554cd19be1b99692f11171ef/leo/plugins/viewrendered3/asciidoc3/html5.conf#L711)
    - Upstream: https://github.com/leo-editor/leo-editor/pull/3987
    - Unstable: https://github.com/NixOS/nixpkgs/pull/332425
* [x] `python3Packages.astropy`: usage of `polyfill.io` is recommended to the users, fixed upstream https://github.com/astropy/astropy/pull/16629
    - unstable: #323658
    - 24.05: #324392
* [x] `python3Packages.django-mdeditor`: possibly impacted, the [non minified JS file of the editor loads KaTeX from a domain controlled by the bad actor](https://github.com/pylixm/django-mdeditor/blob/1da873505c46a0eeafd180069dcefa250e4dae4a/mdeditor/static/mdeditor/js/editormd.js#L4182-L4183)
    - Upstream: https://github.com/pylixm/django-mdeditor/pull/184
    - unstable: https://github.com/NixOS/nixpkgs/pull/347565
    - 24.05: https://github.com/NixOS/nixpkgs/pull/348478
* [x] `python3Packages.nikola`: [fixed upstream in 8.3.1](https://github.com/getnikola/nikola/commit/f7c2e915e6386b89a774e7e1c57290e8a9749f15)
    - unstable: #323572
    - 24.05: #325098
* [x] `python3Packages.pdoc`: [fixed upstream in 14.5.1](https://github.com/mitmproxy/pdoc/commit/726b8f2e365fe8afeb3604a7c73d19b460395d58)
   - unstable: #323578
   - 24.05: #323615
* [x] `yt-dlp`: `douyutv` module is [impacted if the download from CloudFlare CDN fails](https://github.com/yt-dlp/yt-dlp/blob/61edf57f8f13f6dfd81154174e647eb5fdd26089/yt_dlp/extractor/douyutv.py#L28)
  - Upstream: https://github.com/yt-dlp/yt-dlp/pull/10347
  - unstable: #325367
  - 24.05: #325472
* [x] `quarto`: [fixed upstream in 1.5.24](https://github.com/quarto-dev/quarto-cli/commit/27c03ce631bf913342064e904af49746eb84aaa9) / [1.4.557](https://github.com/quarto-dev/quarto-cli/blob/v1.4.557/news/changelog-1.4.md)
   - unstable: #323132
   - 24.05: #323571
* [x] `rstudio`: seems to embed a copy of `quarto`
   - Fixed in nixpkgs since we fixed `quarto`, nixpkgs rstudio use the "system quarto" thanks to a custom patch
* [ ] `rubyPackages.jekyll-spaceship`: used in the [MathJax processor](https://github.com/jeffreytse/jekyll-spaceship/blob/c24aa9652baf6c1f965713165674974cd9119b51/lib/jekyll-spaceship/processors/mathjax-processor.rb#L10)
  - Upstream: https://github.com/jeffreytse/jekyll-spaceship/pull/98
* [ ] `t-rex`: seems to [load a resource from `cdn.polyfill.io` via a minified JS file](https://github.com/t-rex-tileserver/t-rex/blob/30e534035fa4148e5e0ac202ab064a3cf6c9f018/t-rex-webserver/src/static/viewer.js)

## Not Impacted

* `adguardhome`: filter lists
* `affine`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `alice-ng`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `clash-verge-rev`: usage of [V2Ray geosites.dat](https://github.com/v2fly/domain-list-community)
* `clash-verge`: usage of [V2Ray geosites.dat](https://github.com/v2fly/domain-list-community)
* `coursera-dl`: Not directly impacted but upstream README should [not advise to use `cdn.bootcss.com`](https://github.com/coursera-dl/coursera-dl/blob/10ba6b8d8c30798a45d45db2dc147edf3b455350/README.md?plain=1#L344)
* `deepin.deepin-voice-note`:usages of [`cdn.bootcdn.net` are commented](https://github.com/linuxdeepin/deepin-voice-note/blob/8b87186dd58a5b0ab85849bdfb1552257561d1f8/assets/web/index.html#L12)
* `dismap`: static detection lists [[0]](https://github.com/zhzyker/dismap/blob/bb670d2b0b26ca9f52cb25a6a5757e776d43ab5e/configs/rule.go#L522-L523) [[1]](https://github.com/zhzyker/dismap/blob/bb670d2b0b26ca9f52cb25a6a5757e776d43ab5e/configs/rule.go#L3266)
* `documenso`: [ESLint rule to not use `polyfill.io`](https://github.com/vercel/next.js/blob/b1eab7fb5ed9b0fdce96f36a0f8dc7771efaba2f/packages/eslint-plugin-next/src/rules/no-unwanted-polyfillio.ts)
* `eclipses.eclipse-jee`: used in [the README of a JS dep](https://github.com/mrmckeb/typescript-plugin-css-modules/blob/4879b0418610eff871472ffa2cc592728d84d2be/README.md?plain=1#L239)
* `eclipse-committers`: used in [the README of a JS dep](https://github.com/mrmckeb/typescript-plugin-css-modules/blob/4879b0418610eff871472ffa2cc592728d84d2be/README.md?plain=1#L239)
* `firebase-tools`: used in the [the README of a JS dep](https://github.com/matthew-andrews/isomorphic-fetch/blob/fc5e0d0d0b180e5b4c70b2ae7f738c50a9a51b25/README.md?plain=1#L57)
* `geph.cli`: probably not impacted, seems to be a static list
* `gowitness`: static list from [wappalizer](https://github.com/tunetheweb/wappalyzer/blob/e0c0009302ec8880aa24217dd7281898a9833b40/src/technologies/p.json#L2168)
* `grafana`: hit from a JS map file
* `gramma`: used in the [the README of a JS dep](https://github.com/matthew-andrews/isomorphic-fetch/blob/fc5e0d0d0b180e5b4c70b2ae7f738c50a9a51b25/README.md?plain=1#L57)
* `grafana-image-renderer`: used in the [the README of a JS dep](https://github.com/matthew-andrews/isomorphic-fetch/blob/fc5e0d0d0b180e5b4c70b2ae7f738c50a9a51b25/README.md?plain=1#L57)
* `heroic-unwrapped`: used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `hedgedoc`: used in [the sample file of JS dep](https://github.com/Azure/azure-storage-node/blob/6873387fc65bad6d577babe278be2ee2e6071493/browser/samples/sample-blob.html#L7)
* `hsd`: used in [a static list](https://github.com/Azure/azure-storage-node/blob/6873387fc65bad6d577babe278be2ee2e6071493/browser/samples/sample-blob.html#L7)
* `httpx`: static list from [wapalizer](https://github.com/tunetheweb/wappalyzer/blob/e0c0009302ec8880aa24217dd7281898a9833b40/src/technologies/p.json#L2168)
* `jellyseerr`: mention of polyfill.io in some polyfill scripts but it's only comments and nothing is loaded remotely
* `katana`: static list from [wappalizer](https://github.com/tunetheweb/wappalyzer/blob/e0c0009302ec8880aa24217dd7281898a9833b40/src/technologies/p.json#L2168)
* `ledfx`: hit from a JS map file
* `libhttpseverywhere`: [static ruleset](https://gitlab.gnome.org/GNOME/libhttpseverywhere/-/blob/6da08ef1ade9ea267cecf14dd5cb2c3e6e5e50cb/data/default.rulesets)
* `limesurvey`: static use in the [translation file of a dep](https://github.com/twbs/bootstrap/blob/008bc237c46ddb0aad090458643d0c49c7d4234e/site/data/translations.yml#L39)
* `mediawiki`: used in the [README of a JS dep](https://github.com/GoogleChromeLabs/intersection-observer/blob/a7874945a27061d01e4076b8aae8b30abc756e97/README.md?plain=1#L173)
* `minio`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `minio_legacy_fs`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `python311Packages.mlflow`: hit from a JS map file
* `meshcentral`: used in the [the README of a JS dep](https://github.com/matthew-andrews/isomorphic-fetch/blob/fc5e0d0d0b180e5b4c70b2ae7f738c50a9a51b25/README.md?plain=1#L57)
* `mopidy-iris`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `music-player`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `nekoray`: usage of [V2Ray geosites.dat](https://github.com/v2fly/domain-list-community)
* `netdata`: hit from a JS map file
* `nginx-doc`: mentioned in the [njs node_modules doc](https://nginx.org/en/docs/njs/node_modules.html)
* `nextcloud28`: used on the [documentation website of a PHP dep](https://github.com/RubixML/ML/blame/3b7032a4f21ae597662682254afca1bbdbbcf6d1/mkdocs.yml#L325)
* `nextcloud29`: used on the [documentation website of a PHP dep](https://github.com/RubixML/ML/blame/3b7032a4f21ae597662682254afca1bbdbbcf6d1/mkdocs.yml#L325)
* `ntfy-sh`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `nuclei`: static list from [wapalizer](https://github.com/tunetheweb/wappalyzer/blob/e0c0009302ec8880aa24217dd7281898a9833b40/src/technologies/p.json#L2168)
* `ooniprobe-cli`: used in [a static list](https://github.com/ooni/probe-cli/blob/8ba994536eab0f6474c1fd5cc5c35c400b9a6b7c/internal/enginenetx/bridgespolicy.go#L103)
* `openobserve`: used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `oxlint`: [lint rule to not use polyfill.io](https://github.com/oxc-project/oxc/blob/54c653ebd44e0d5968dfac0a983c7f152dede732/crates/oxc_linter/src/rules/nextjs/no_unwanted_polyfillio.rs#L14)
* `outline`: mentioned in the docs of JS deps (autotrack, focus-visible, isomorphic-fetch)
* `pencil`: only used in commented code
* `peertube`: only used in the docs and README of JS deps (focus-visible, isomorphic-fetch, node-media-server, superagent)
* `promptfoo`: mentioned in [the changelog of a JS dep](https://github.com/josdejong/mathjs/blob/81206aebba5ea45f80aeafbef7f33b290ed125d1/HISTORY.md?plain=1#L59)
* `python3Packages.bilibili-api-python`: used in [a webpage that does not seem to be directly used by the Python package](https://github.com/Nemo2011/bilibili-api/blob/48e6350ccd9596dadf65a6443927c9ccfcdfd6c6/bilibili_api/data/geetest/captcha.html#L191)
* `python3Packages.sphinx-rtd-theme`: [comment string in a PO file](https://github.com/readthedocs/sphinx_rtd_theme/blob/28c377f99a0fb8a6a7545ceaa599b7afd082d344/sphinx_rtd_theme/locale/zh_CN/LC_MESSAGES/sphinx.po#L8)
* `python3Packages.ray`: hit from a JS map file
* `quickwit`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `react-static`: used in the [README of a JS dep](https://github.com/GoogleChromeLabs/intersection-observer/blob/a7874945a27061d01e4076b8aae8b30abc756e97/README.md?plain=1#L173)
* `rocketchat-desktop`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)
* `serverless`: used in the [the README of a JS dep](https://github.com/ladjs/superagent/blob/3317168b52f7b8aa1dbfb439fee2048c8d25a45f/README.md?plain=1#L86)
* `sing-geosite`: static DB file
* `sitespeed-io`: used in the [the README of a JS dep](https://github.com/matthew-andrews/isomorphic-fetch/blob/fc5e0d0d0b180e5b4c70b2ae7f738c50a9a51b25/README.md?plain=1#L57) and various static lists
* `spacevim`: not directly impacted [it was removed from their doc website](https://github.com/SpaceVim/SpaceVim/commit/1fae37933e79af0c77111c7dd09553faac5dd044)
* `seclists`: static lists
* `stevenblack-blocklist`: static lists
* `torq`: hit from a JS map file
* `trilium-desktop`: mentioned in [the README of a JS dep](https://github.com/matthew-andrews/isomorphic-fetch/blob/fc5e0d0d0b180e5b4c70b2ae7f738c50a9a51b25/README.md?plain=1#L57)
* `trilium-server`: mentioned in [the README of a JS dep](https://github.com/matthew-andrews/isomorphic-fetch/blob/fc5e0d0d0b180e5b4c70b2ae7f738c50a9a51b25/README.md?plain=1#L57)
* `v2ray-domain-list-community`: static list
* `vieb`: static list from uBlock
* `wad`: [copy of the wappalyzer list](https://github.com/CERN-CERT/WAD/blob/21c6a5ed3df8aa6d64a6862408ab4abf05a151e0/wad/etc/apps.json)
* `whitebophir`: usage of polyfills mentioning `polyfill.io` in comment strings
* `zammad`: used in [test data](https://github.com/zammad/zammad/blob/fda54118ce6bc141132fc5394e2d5e64328793b9/test/data/vcr_cassettes/freshdesk_import.yml#L71)
* `zrok`: only used as a string in a warning message of [a JS dep](https://github.com/remix-run/react-router/blob/2f25789e60412aa5ed02442f81b315b1a2407562/packages/react-router-dom/index.tsx#L1469)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323379
