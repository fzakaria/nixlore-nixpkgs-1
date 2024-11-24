From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add `--enable-wayland-ime` flag to all Electron packages that uses `NIXOS_OZONE_WL`
Date: Sun, 24 Nov 2024 13:06:50 +0000
Message-ID: <358620.c2495989685@nixpkgs.nixlore.dev>
In-Reply-To: <358620@nixpkgs.nixlore.dev>
References: <358620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358620#issuecomment-2495989685
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
this path will be fetched (0.06 MiB download, 0.32 MiB unpacked):
  /nix/store/88qfwfcy14r5gha7ysb8534dydp3xilb-nixpkgs-review-2.10.4
copying path '/nix/store/88qfwfcy14r5gha7ysb8534dydp3xilb-nixpkgs-review-2.10.4' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 23, done.
remote: Counting objects: 100% (20/20), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 11 (delta 8), reused 4 (delta 3), pack-reused 0 (from 0)
Unpacking objects: 100% (11/11), 1.63 KiB | 557.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]                master     -> refs/nixpkgs-review/0
$ git worktree add /home/*/.cache/nixpkgs-review/rev-8ae2932d567cbe792ddfebd537be6fd66f594179/nixpkgs 3f038acf2daed76afe3a96edd8a2e604db8924e0
Preparing worktree (detached HEAD 3f038acf2dae)
Updating files: 100% (44499/44499), done.
HEAD is now at 3f038acf2dae ufetch: 0.3 -> 0.4 (#358611)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/*/.cache/nixpkgs-review/rev-8ae2932d567cbe792ddfebd537be6fd66f594179/nixpkgs nixpkgs-overlays=/tmp/tmpdr8p23xi -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 8ae2932d567cbe792ddfebd537be6fd66f594179
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/*/.cache/nixpkgs-review/rev-8ae2932d567cbe792ddfebd537be6fd66f594179/nixpkgs nixpkgs-overlays=/tmp/tmpdr8p23xi -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
132 packages updated:
1password 1password affine altair anytype aws-azure-login bazecor beekeeper-studio beeper betaflight-configurator bitwarden-desktop bitwarden-directory-connector blockbench brave bruno caprine chatzone-desktop chromium cider cider code codium cursor deltachat-desktop discord discord-canary discord-development discord-ptb drawio drawio-headless element-desktop element-desktop emuflight-configurator fast-cli feishin ferdium figma-linux flaresolverr framesh franz freetube geogebra github-desktop gitify gitkraken goofcord google-chrome gotenberg grafana-kiosk gridtracker httptoolkit icestudio inav-configurator itch jitsi-meet-electron joplin-desktop kando keybase-gui koodo-reader kuro legcord lens-desktop lunarclient mattermost-desktop mermaid-cli mermaid-filter microsoft-edge morgen mqtt-explorer muffon mullvad-vpn multiviewer-for-f1 netflix-via-google-chrome nwjs nwjs obsidian OnlyKey pandoc-drawio-filter percollate pinegrow pinegrow pinnwand playwright-test plexamp podman-desktop popcorntime postman proton-pass protonmail-desktop puppeteer-cli python3.11-django-filingcabinet python3.11-great-tables python3.11-mkdocs-drawio-exporter python3.11-pytest-playwright python3.11-shiny python3.12-django-filingcabinet python3.12-great-tables python3.12-mkdocs-drawio-exporter python3.12-pytest-playwright python3.12-shiny r2modman redact redisinsight revolt-desktop ride session-desktop Sharedown signal-desktop single-file-cli sitespeed-io slack spotify spotifywm teams-for-linux tidal-hifi uhk-agent uhk-udev-rules ungoogled-chromium upscayl vhs vivaldi vscode vscode-extension-yzane-markdown-pdf vscode-with-extensions vscodium wavebox wayback wootility youtube-music ytmdesktop zettlr zulip

$ nix build --file /nix/store/88qfwfcy14r5gha7ysb8534dydp3xilb-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/*/.cache/nixpkgs-review/rev-8ae2932d567cbe792ddfebd537be6fd66f594179/nixpkgs nixpkgs-overlays=/tmp/tmpdr8p23xi --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/*/.cache/nixpkgs-review/rev-8ae2932d567cbe792ddfebd537be6fd66f594179/nixpkgs --argstr nixpkgs-config-path /tmp/tmpap0htciy.nix --argstr attrs-path /home/*/.cache/nixpkgs-review/rev-8ae2932d567cbe792ddfebd537be6fd66f594179/attrs.nix
error: builder for '/nix/store/rdk1915j2caqdin2gkjkicc9z06j6h9j-Cider-linux-appimage-x64.AppImage.drv' failed with exit code 1;
       last 10 log lines:
       > ***
       > Unfortunately, we cannot download file Cider-linux-appimage-x64.AppImage automatically.
       > Please go to https://cidercollective.itch.io/cider to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 Cider-linux-appimage-x64.AppImage
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/Cider-linux-appimage-x64.AppImage
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/rdk1915j2caqdin2gkjkicc9z06j6h9j-Cider-linux-appimage-x64.AppImage.drv'.
error: 1 dependencies of derivation '/nix/store/9xl44clvxpck74rbs79824z40zwl15j0-cider-2-2.5.0-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/27r13psy895c4gf072jfsiy152z5726s-cider-2.5.0-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/whdx7rvp6ch6n81i923vzf4fzvw5rndz-cider-2-2.5.0-init.drv' failed to build
[7/158/614 built (1 failed), 16/1875/2387 copied (26820.6/37041.5 MiB), 11046.9/13269.9 MiB DL] building offline (buildPhase): downloading https://registry.yarnpkg.com/@babel/plugin-transform-numeric-separator/-/plugin-transform-nu[7/158/614 built (1 failed), 16/1875/2387 copied (26824.6/37041.5 MiB), 11047.6/13269.9 MiB DL] building offline (buildPhase): downloading https://registry.yarnpkg.com/@babel/plugin-transform-numeric-separator/-/plugin-transform-nu[7/158/614 built (1 failed), 16/1875/2387 copied (26828.1/37041.5 MiB), 11048.3/13269.9 MiB DL] building offline (buildPhase): downloading https://registry.yarnpkg.com/@babel/plugin-transform-numeric-separator/-/plugin-transform-nu[7/158/614 built (1 failed), 16/1875/2387 copied (26830.9/37041.5 MiB), 11048.6/13269.9 MiB DL] building offline (buildPhase): downloading https://registry.yarnpkg.com/@babel/plugin-transform-numeric-separator/-/plugin-transform-nu[7/158/614 built (1 failed), 16/1875/2387 copied (26833.1/37041.5 MiB), 11049.1/13269.9 MiB DL] building offline (buildPhase): downloading https://registry.yarnpkg.com/@babel/plugin-transform-numeric-separator/-/plugin-transform-nu
error: 1 dependencies of derivation '/nix/store/ply2qj3gww1mwp46il556lanmmdnr1qm-cider-2-2.5.0-bwrap.drv' failed to build
error: 2 dependencies of derivation '/nix/store/vvhrq315xlj9y35lb4f4szjccggaxqhp-cider-2-2.5.0.drv' failed to build
error: builder for '/nix/store/ss60h88y6lql2x66aps2jjyk2ia8ha8q-pinnwand-1.6.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       > test/integration/test_http_website.py::DeprecatedWebsiteTestCase::test_website_hex
       >   /build/source/src/pinnwand/handler/website.py:408: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
       >     if file.paste.exp_date < datetime.utcnow():
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/integration/test_http_api.py::APIv1TestCase::test_api_new_many_file - TimeoutError: Operation timed out after 5 seconds
       > FAILED test/integration/test_http_website.py::WebsiteTestCase::test_website_create_post_many - TimeoutError: Operation timed out after 5 seconds
       > =========== 2 failed, 107 passed, 1 xfailed, 950 warnings in 52.84s ============
       For full logs, run 'nix log /nix/store/ss60h88y6lql2x66aps2jjyk2ia8ha8q-pinnwand-1.6.0.drv'.
error: builder for '/nix/store/0wzxlqrnac9334xa177pks4m1mh72vb2-gotenberg-8.9.1.drv' failed with exit code 1;
       last 10 log lines:
       > {"level":"debug","logger":"nixstorezkb5z6q718n8d1pmvii00w2hspdix4zr-libreoffice-24.2.7.2-wrappedliblibreofficeprogramsoffice.bin","msg":"unix process killed"}
       > {"level":"debug","msg":"'/build/a307da95-8d8a-4b00-ab0d-1f3d5939e77e/302ff7da-3fcc-4546-9c6e-da63e5f90b8c' LibreOffice's user profile directory removed"}
       > --- FAIL: TestLibreOfficeProcess_pdf (33.38s)
       >     --- FAIL: TestLibreOfficeProcess_pdf/success_(PDF/A-3b) (5.01s)
       >         libreoffice_test.go:520: setup error: LibreOffice socket not available: context deadline exceeded
       >     --- FAIL: TestLibreOfficeProcess_pdf/success_(PDF/UA) (5.01s)
       >         libreoffice_test.go:520: setup error: LibreOffice socket not available: context deadline exceeded
       > FAIL
       > FAIL     github.com/gotenberg/gotenberg/v8/pkg/modules/libreoffice/api   44.071s
       > FAIL
       For full logs, run 'nix log /nix/store/0wzxlqrnac9334xa177pks4m1mh72vb2-gotenberg-8.9.1.drv'.
error: builder for '/nix/store/lrxrilmhbqijjvfn6vy1niyplnszl7y6-deltachat-desktop-1.48.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       > Node.js v20.18.0
       >  ELIFECYCLE  Command failed with exit code 1.
       > /build/source/packages/frontend:
       >  ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  @deltachat-desktop/frontend@ build: `pnpm build:ts && pnpm build:themes && pnpm build:static && pnpm build:source-map-support && pnpm build:scss`
       > Exit status 1
       > /build/source/packages/target-electron:
       >  ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  @deltachat-desktop/target-electron@1.48.0 build: `pnpm build:locales && pnpm build:backend && pnpm --filter=@deltachat-desktop/frontend build && pnpm build:compose-frontend`
       > Exit status 1
       >  ELIFECYCLE  Command failed with exit code 1.
       For full logs, run 'nix log /nix/store/lrxrilmhbqijjvfn6vy1niyplnszl7y6-deltachat-desktop-1.48.0.drv'.
error: 4 dependencies of derivation '/nix/store/cr13j0nqd2i970pdqbn2myrb881fjc9v-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/svfy0kanzq155b38884zrf9p9pb57zqk-review-shell.drv' failed to build
5 packages failed to build:
cider-2 deltachat-desktop gotenberg pinnwand pinnwand.dist

141 packages built:
_1password-gui _1password-gui-beta affine altair anytype aws-azure-login bazecor beekeeper-studio beeper betaflight-configurator bitwarden-desktop bitwarden-directory-connector blockbench brave bruno caprine chatzone-desktop chromium chromium.sandbox cider code-cursor discord discord-canary discord-development discord-ptb drawio drawio-headless element-desktop element-desktop-wayland emuflight-configurator fast-cli feishin ferdium figma-linux flaresolverr framesh franz freetube geogebra6 github-desktop gitify gitkraken goofcord google-chrome grafana-kiosk gridtracker httptoolkit icestudio inav-configurator itch jitsi-meet-electron joplin-desktop kando keybase-gui koodo-reader kuro legcord lens lunar-client mattermost-desktop mermaid-cli mermaid-filter microsoft-edge morgen mqtt-explorer muffon mullvad-vpn multiviewer-for-f1 netflix nwjs nwjs-sdk obsidian onlykey pandoc-drawio-filter pandoc-drawio-filter.dist percollate pinegrow pinegrow6 playwright-test plexamp podman-desktop popcorntime postman proton-pass protonmail-desktop puppeteer-cli python311Packages.django-filingcabinet python311Packages.django-filingcabinet.dist python311Packages.great-tables python311Packages.great-tables.dist python311Packages.mkdocs-drawio-exporter python311Packages.mkdocs-drawio-exporter.dist python311Packages.pytest-playwright python311Packages.pytest-playwright.dist python311Packages.shiny python311Packages.shiny.dist python312Packages.django-filingcabinet python312Packages.django-filingcabinet.dist python312Packages.great-tables python312Packages.great-tables.dist python312Packages.mkdocs-drawio-exporter python312Packages.mkdocs-drawio-exporter.dist python312Packages.pytest-playwright python312Packages.pytest-playwright.dist python312Packages.shiny python312Packages.shiny.dist r2modman redact redisinsight revolt-desktop ride session-desktop sharedown signal-desktop single-file-cli sitespeed-io slack spotify spotifywm teams-for-linux tidal-hifi uhk-agent uhk-udev-rules ungoogled-chromium ungoogled-chromium.sandbox upscayl vhs vivaldi vscode vscode-extensions.yzane.markdown-pdf vscode-fhs vscode-with-extensions vscodium vscodium-fhs wavebox wayback wootility youtube-music ytmdesktop zettlr zulip

error: build log of '/nix/store/vvhrq315xlj9y35lb4f4szjccggaxqhp-cider-2-2.5.0.drv^*' is not available
error: build log of '/nix/store/w0cygivwz4ykfkaii9kajjj3ymzcp2m4-cider-2-2.5.0' is not available
$ /nix/store/ixjixjj9f1k7h8rqab8frjhl6gm8k466-nix-2.18.8/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/*/.cache/nixpkgs-review/rev-8ae2932d567cbe792ddfebd537be6fd66f594179/nixpkgs --argstr nixpkgs-config-path /tmp/tmpap0htciy.nix --argstr attrs-path /home/*/.cache/nixpkgs-review/rev-8ae2932d567cbe792ddfebd537be6fd66f594179/attrs.nix --nix-path nixpkgs=/home/*/.cache/nixpkgs-review/rev-8ae2932d567cbe792ddfebd537be6fd66f594179/nixpkgs nixpkgs-overlays=/tmp/tmpdr8p23xi /nix/store/88qfwfcy14r5gha7ysb8534dydp3xilb-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
this derivation will be built:
  /nix/store/61krx4bfhxkg4gl4irym05vjz1nwl142-env.drv
building '/nix/store/61krx4bfhxkg4gl4irym05vjz1nwl142-env.drv'...
warning: collision between (3300+ lines)
```
