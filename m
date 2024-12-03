From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_code-server_4.91.1_=E2=86=92_4.96.2?=
Date: Tue, 03 Dec 2024 07:06:13 +0000
Message-ID: <361349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361349
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I would like to request an update on this package. I tried overriding sources with overlay, but build phase fails when patching esbuild which I have no idea how to fix.
```nix
 final: prev: {
  code-server = prev.code-server.overrideAttrs (old: rec {
    version = "4.95.3";
    src = prev.fetchFromGitHub {
      owner = "coder";
      repo = "code-server";
      rev = "v${version}";
      fetchSubmodules = true;
      hash = "sha256-BjuQwQEZFW/STJapI8GCBeh+x3cSuF80SkuLl7qpsAI=";
    };
    yarnCache = old.yarnCache.overrideAttrs {outputHash = "sha256-3xDinhLSZJoz7N7Z/+ttDLh82fwyunOTeSE3ULOZcHA=";};
  });
}
```
```
$ nix log /nix/store/s30sf7inpw36qlyvcm8pjlaxzabpr6k0-code-server-4.95.3.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/s30sf7inpw36qlyvcm8pjlaxzabpr6k0-code-server-4.95.3.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/a6pgq9vhd1qp67sijb6q26lbhnr12614-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/39mgsaw2pakmr75vrwfvrj539s30yl12-build-vscode-nogit.patch
patching file ci/build/build-vscode.sh
Hunk #1 succeeded at 65 with fuzz 1 (offset 7 lines).
Hunk #2 succeeded at 116 (offset 12 lines).
patching script interpreter paths in ./ci
./ci/build/build-code-server.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/build/build-lib.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/build/build-packages.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/build/build-release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/build/build-standalone-release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/build/clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/build/code-server-nfpm.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./ci/build/code-server.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./ci/build/npm-postinstall.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./ci/build/build-vscode.sh.orig: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/build/build-vscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/dev/doctoc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/dev/gen_icons.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./ci/dev/lint-scripts.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/dev/postinstall.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/dev/test-e2e.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/dev/test-integration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/dev/test-native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/dev/test-scripts.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/dev/test-unit.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/lib.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/release-image/entrypoint-catatonit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./ci/release-image/entrypoint.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./ci/steps/brew-bump.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/steps/docker-buildx-push.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/steps/publish-npm.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./ci/steps/steps-lib.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/n7ya7dxp602ynrax5ciibahqsj22vzhk-code-server-4.95.3-x86_64-linux-yarn-cache".
Done in 0.05s.
'/build/source/.node-gyp/20.18.1/include' -> '/nix/store/wfxq6w9bkp5dcfr8yb6789b0w7128gnb-nodejs-20.18.1/include'
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Applying patch patches/integration.diff
patching file lib/vscode/src/vs/server/node/server.main.ts
patching file lib/vscode/src/vs/base/common/processes.ts
patching file lib/vscode/src/vs/workbench/browser/parts/dialogs/dialogHandler.ts
patching file lib/vscode/src/vs/workbench/browser/client.ts
patching file lib/vscode/src/vs/workbench/browser/web.main.ts
patching file lib/vscode/src/vs/base/common/product.ts
patching file lib/vscode/src/vs/code/browser/workbench/workbench-dev.html
patching file lib/vscode/src/vs/code/browser/workbench/workbench.html
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/server-main.ts

Applying patch patches/base-path.diff
patching file lib/vscode/src/vs/base/common/network.ts
patching file lib/vscode/src/vs/code/browser/workbench/workbench-dev.html
patching file lib/vscode/src/vs/code/browser/workbench/workbench.html
patching file lib/vscode/src/vs/platform/remote/browser/browserSocketFactory.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/base/common/product.ts
patching file lib/vscode/src/vs/code/browser/workbench/workbench.ts
patching file lib/vscode/src/vs/platform/extensionResourceLoader/common/extensionResourceLoader.ts

Applying patch patches/proposed-api.diff
patching file lib/vscode/src/vs/workbench/services/extensions/common/extensions.ts
patching file lib/vscode/src/vs/workbench/services/extensions/common/extensionsProposedApi.ts

Applying patch patches/marketplace.diff
patching file lib/vscode/src/vs/platform/product/common/product.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/platform/extensionResourceLoader/common/extensionResourceLoader.ts

Applying patch patches/webview.diff
patching file lib/vscode/src/vs/workbench/services/environment/browser/environmentService.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/workbench/contrib/webview/browser/pre/index.html
patching file lib/vscode/src/vs/workbench/contrib/webview/browser/pre/index-no-csp.html
patching file lib/vscode/src/vs/workbench/services/extensions/worker/webWorkerExtensionHostIframe.html

Applying patch patches/disable-builtin-ext-update.diff
patching file lib/vscode/src/vs/workbench/contrib/extensions/browser/extensionsWorkbenchService.ts

Applying patch patches/insecure-notification.diff
patching file lib/vscode/src/vs/workbench/browser/client.ts

Applying patch patches/update-check.diff
patching file lib/vscode/src/vs/workbench/browser/client.ts
patching file lib/vscode/src/vs/base/common/product.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/server/node/serverEnvironmentService.ts

Applying patch patches/logout.diff
patching file lib/vscode/src/vs/base/common/product.ts
patching file lib/vscode/src/vs/server/node/serverEnvironmentService.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/workbench/browser/client.ts

Applying patch patches/store-socket.diff
patching file lib/vscode/src/vs/workbench/api/node/extHostExtensionService.ts
patching file lib/vscode/src/vs/workbench/api/node/extensionHostProcess.ts

Applying patch patches/proxy-uri.diff
patching file lib/vscode/src/vs/base/common/product.ts
patching file lib/vscode/src/vs/platform/remote/browser/remoteAuthorityResolverService.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/workbench/contrib/terminal/common/terminalEnvironment.ts
patching file lib/vscode/src/vs/code/browser/workbench/workbench.ts
patching file lib/vscode/src/vs/workbench/contrib/remote/browser/remoteExplorer.ts

Applying patch patches/unique-db.diff
patching file lib/vscode/src/vs/workbench/services/storage/browser/storageService.ts

Applying patch patches/local-storage.diff
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/workbench/browser/web.api.ts
patching file lib/vscode/src/vs/workbench/services/environment/browser/environmentService.ts
patching file lib/vscode/src/vs/workbench/services/configuration/browser/configurationService.ts

Applying patch patches/service-worker.diff
patching file lib/vscode/src/vs/base/common/product.ts
patching file lib/vscode/src/vs/workbench/browser/client.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts

Applying patch patches/sourcemaps.diff
patching file lib/vscode/build/gulpfile.reh.js

Applying patch patches/external-file-actions.diff
patching file lib/vscode/src/vs/workbench/browser/web.api.ts
patching file lib/vscode/src/vs/workbench/services/environment/browser/environmentService.ts
patching file lib/vscode/src/vs/server/node/serverEnvironmentService.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/workbench/browser/contextkeys.ts
patching file lib/vscode/src/vs/workbench/contrib/files/browser/fileActions.contribution.ts
patching file lib/vscode/src/vs/workbench/common/contextkeys.ts
patching file lib/vscode/src/vs/workbench/services/dialogs/browser/simpleFileDialog.ts
patching file lib/vscode/src/vs/workbench/contrib/files/browser/views/explorerViewer.ts
patching file lib/vscode/src/vs/platform/files/node/diskFileSystemProviderServer.ts

Applying patch patches/telemetry.diff
patching file lib/vscode/src/vs/server/node/serverServices.ts
patching file lib/vscode/src/vs/server/node/telemetryClient.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/base/common/product.ts
patching file lib/vscode/src/vs/platform/product/common/product.ts

Applying patch patches/cli-window-open.diff
patching file lib/vscode/src/vs/workbench/contrib/terminal/browser/remoteTerminalBackend.ts

Applying patch patches/getting-started.diff
patching file lib/vscode/src/vs/workbench/contrib/welcomeGettingStarted/browser/gettingStarted.ts
patching file lib/vscode/src/vs/workbench/contrib/welcomeGettingStarted/browser/media/gettingStarted.css
patching file lib/vscode/src/vs/workbench/browser/web.api.ts
patching file lib/vscode/src/vs/workbench/services/environment/browser/environmentService.ts
patching file lib/vscode/src/vs/server/node/serverEnvironmentService.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/workbench/browser/contextkeys.ts
patching file lib/vscode/src/vs/workbench/common/contextkeys.ts

Applying patch patches/keepalive.diff
patching file lib/vscode/src/vs/platform/request/node/proxy.ts

Applying patch patches/clipboard.diff
patching file lib/vscode/src/vs/workbench/api/browser/mainThreadCLICommands.ts
patching file lib/vscode/src/vs/workbench/api/node/extHostCLIServer.ts
patching file lib/vscode/src/vs/workbench/contrib/terminal/browser/remoteTerminalBackend.ts
patching file lib/vscode/src/vs/platform/environment/common/argv.ts
patching file lib/vscode/src/vs/platform/environment/node/argv.ts
patching file lib/vscode/src/vs/server/node/server.cli.ts

Applying patch patches/display-language.diff
patching file lib/vscode/src/vs/server/node/serverServices.ts
patching file lib/vscode/src/vs/platform/environment/common/environmentService.ts
patching file lib/vscode/src/vs/server/node/remoteLanguagePacks.ts
patching file lib/vscode/src/vs/server/node/webClientServer.ts
patching file lib/vscode/src/vs/server/node/serverEnvironmentService.ts
patching file lib/vscode/src/vs/platform/languagePacks/browser/languagePacks.ts
patching file lib/vscode/src/vs/workbench/services/localization/electron-sandbox/localeService.ts
patching file lib/vscode/src/vs/workbench/contrib/extensions/browser/extensionsActions.ts
patching file lib/vscode/build/gulpfile.reh.js
patching file lib/vscode/src/vs/workbench/workbench.web.main.internal.ts

Now at patch patches/display-language.diff
patching file lib/vscode/build/gulpfile.reh.js
Hunk #1 succeeded at 337 (offset 69 lines).
Hunk #2 succeeded at 353 (offset 69 lines).
Hunk #3 succeeded at 464 (offset 83 lines).
patching script interpreter paths in .
./install.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/.devcontainer/install-vscode.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/.devcontainer/post-create.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/build/azure-pipelines/common/extract-telemetry.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/build/azure-pipelines/linux/apt-retry.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/build/azure-pipelines/linux/setup-env.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/build/azure-pipelines/linux/verify-glibc-requirements.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/b>
./lib/vscode/extensions/git/src/askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/extensions/git/src/askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/extensions/git/src/git-editor-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/extensions/git/src/git-editor.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/extensions/git/src/ssh-askpass-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/extensions/git/src/ssh-askpass.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/extensions/vscode-test-resolver/scripts/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/resources/darwin/bin/code.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/resources/linux/bin/code.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/resources/linux/debian/postinst.template: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/resources/linux/debian/postrm.template: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/resources/linux/debian/prerm.template: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/resources/linux/snap/electron-launch: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/resources/server/bin/helpers/check-requirements-linux-legacy.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/>
./lib/vscode/resources/server/bin-dev/helpers/browser.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/resources/server/bin-dev/remote-cli/code.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/code-cli.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/code-server.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/code-web.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/code.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/generate-definitelytyped.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/node-electron.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/test-documentation.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/test-integration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/test-remote-integration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/test-web-integration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/scripts/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/src/vs/base/node/cpuUsage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
./lib/vscode/src/vs/base/node/ps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
./lib/vscode/src/vs/base/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash"
patching script interpreter paths in .
jq: error: Could not open file ./lib/vscode/build/node_modules/esbuild/package.json: No such file or directory
```
## Package Information

- Package name: code-server
- Latest released version: [4.96.2](https://github.com/coder/code-server/releases/tag/v4.96.2)
- Current version on the unstable channel: 4.91.1
- Current version on the stable/release channel: 4.91.1

## Checklist

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

## Notify maintainers

@offlinehacker @henkery @code-asher

(Additional because they worked a lot on this package) @drupol @dotlambda

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361349
