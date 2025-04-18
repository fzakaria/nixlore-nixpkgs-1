From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 11.5.2 -> 11.6.0
Date: Fri, 18 Apr 2025 17:57:28 +0000
Message-ID: <393960.c2815934612@nixpkgs.nixlore.dev>
In-Reply-To: <393960@nixpkgs.nixlore.dev>
References: <393960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393960#issuecomment-2815934612
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing `aarch64-darwin` builds fail locally with Nixpkgs@`b024ced1aac25639f8ca8fdfc2f8c4fbd66c48ef`. Not sure if this is the same failure as the one seen earlier (latest OfBorg `aarch64-darwin` run seems to have passed).

Apparently something wants to access `/etc/protocols`. @Frostman do you know if your `nixpkgs-review` run on `aarch64-darwin` had sandboxing on?

`nix-info -m`

- system: `"aarch64-darwin"`
- host os: `Darwin 24.4.0, macOS 15.4.1`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.10`

`nix log /nix/store/ahrj4fjgv12qfkf059rsxfpig5f6mrac-grafana-11.6.0.drv`
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/31p9dqw9mkbcys3wd0xlnngiwd4n6gb5-source
source root is source
unpackPhase completed in 57 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
wire: github.com/grafana/grafana/pkg/server: wrote /private/tmp/nix-build-grafana-11.6.0.drv-0/source/pkg/server/wire_gen.go
go: downloading github.com/grafana/cue v0.0.0-20230926092038-971951014e3f
go: downloading github.com/grafana/codejen v0.0.4-0.20230321061741-77f656893a3d
go: downloading github.com/grafana/cuetsy v0.1.11
go: downloading github.com/dave/dst v0.27.3
go: downloading github.com/grafana/cog v0.0.18
go: downloading github.com/kr/text v0.2.0
go: downloading github.com/expr-lang/expr v1.17.0
go: downloading github.com/yalue/merged_fs v1.3.0
go: downloading github.com/santhosh-tekuri/jsonschema/v5 v5.3.1
go: downloading golang.org/x/mod v0.22.0
go: downloading github.com/cockroachdb/apd/v2 v2.0.2
go: downloading github.com/mpvl/unique v0.0.0-20150818121801-cbe035fff7de
go: downloading github.com/emicklei/proto v1.13.2
go: downloading github.com/protocolbuffers/txtpbfmt v0.0.0-20220428173112-74888fd59c2b
go: downloading github.com/cockroachdb/apd v1.1.0
go: downloading github.com/golang/glog v1.2.4
'/private/tmp/nix-build-grafana-11.6.0.drv-0/tmp.UYzzck5JNb/.node-gyp/22.14.0/include' -> '/nix/store/2ribxb3gi87gj4331m6k0ydn0z90zfi7-nodejs-22.14.0/include'
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set cacheFolder to '/nix/store/yzw8gqcdgzspqsklc4dirsfby3jsk9vp-grafana-11.6.0-yarn-offline-cache'
➤ YN0000: · Yarn 4.6.0
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed in 0s 318ms
➤ YN0000: ┌ Post-resolution validation
➤ YN0060: │ @grafana/data is listed by your project with version 11.6.0-pre (p18fe6), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/data is listed by your project with version 11.6.0-pre (p26935), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/runtime is listed by your project with version 11.6.0-pre (p007e0), which doesn't satisfy what @grafana/sql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/runtime is listed by your project with version 11.6.0-pre (p1034d), which doesn't satisfy what @grafana/sql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/runtime is listed by your project with version 11.6.0-pre (p6708e), which doesn't satisfy what @grafana/sql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/runtime is listed by your project with version 11.6.0-pre (pd4ce2), which doesn't satisfy what @grafana/sql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/ui is listed by your project with version 11.6.0-pre (p1dfda), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/ui is listed by your project with version 11.6.0-pre (pc3434), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @testing-library/dom is listed by your project with version 10.4.0 (p64a44), which doesn't satisfy what testing-library-selector and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ eslint is listed by your project with version 9.19.0 (pa7fd0), which doesn't satisfy what @emotion/eslint-plugin and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ marked is listed by your project with version 15.0.6 (p0def0), which doesn't satisfy what @glideapps/glide-data-grid requests (^4.0.10).
➤ YN0060: │ monaco-editor is listed by your project with version 0.34.1 (p650cc), which doesn't satisfy what @kusto/monaco-kusto requests (~0.46.0).
➤ YN0060: │ monaco-editor is listed by your project with version 0.34.1 (p7caec), which doesn't satisfy what @grafana/monaco-logql requests (~0.32.1).
➤ YN0060: │ monaco-editor is listed by your project with version 0.34.1 (p91be2), which doesn't satisfy what @grafana/monaco-logql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react is listed by your project with version 18.3.1 (p05c4c), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react is listed by your project with version 18.3.1 (p49274), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react-dom is listed by your project with version 18.3.1 (p9b326), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react-dom is listed by your project with version 18.3.1 (pa4a01), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react-router-dom is listed by your project with version 5.3.4 (p5e98b), which doesn't satisfy what @grafana/scenes-react and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ rollup is listed by your project with version 4.32.1 (p694e8), which doesn't satisfy what @rollup/pluginutils (via rollup-plugin-sourcemaps) and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ rollup is listed by your project with version 4.32.1 (pbfde0), which doesn't satisfy what @rollup/pluginutils (via rollup-plugin-sourcemaps) and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ rollup is listed by your project with version 4.32.1 (pdf3b2), which doesn't satisfy what @rollup/pluginutils (via rollup-plugin-sourcemaps) and other dependencies request (but they have non-overlapping ranges!).
➤ YN0002: │ @grafana-plugins/grafana-postgresql-datasource@workspace:public/app/plugins/datasource/grafana-postgresql-datasource doesn't provide react-dom (pdd2fa), requested by @grafana/plugin-ui and other dependencies.
➤ YN0002: │ @grafana-plugins/mssql@workspace:public/app/plugins/datasource/mssql doesn't provide react-dom (pfb198), requested by @grafana/plugin-ui and other dependencies.
➤ YN0002: │ @grafana-plugins/mysql@workspace:public/app/plugins/datasource/mysql doesn't provide react-dom (pab173), requested by @grafana/plugin-ui and other dependencies.
➤ YN0002: │ @grafana/eslint-plugin@workspace:packages/grafana-eslint-rules doesn't provide typescript (pd8d33), requested by @typescript-eslint/utils.
➤ YN0002: │ @grafana/flamegraph@workspace:packages/grafana-flamegraph doesn't provide react-dom (p0bf7f), requested by @testing-library/react and other dependencies.
➤ YN0002: │ @grafana/o11y-ds-frontend@workspace:packages/grafana-o11y-ds-frontend doesn't provide react-dom (p13635), requested by @grafana/plugin-ui and other dependencies.
➤ YN0002: │ @grafana/prometheus@workspace:packages/grafana-prometheus [655a6] doesn't provide @lezer/highlight (p546df), requested by @prometheus-io/lezer-promql.
➤ YN0002: │ @grafana/prometheus@workspace:packages/grafana-prometheus [655a6] doesn't provide @testing-library/dom (p9a3ab), requested by @testing-library/react and other dependencies.
➤ YN0002: │ @grafana/prometheus@workspace:packages/grafana-prometheus doesn't provide @lezer/highlight (p539f0), requested by @prometheus-io/lezer-promql.
➤ YN0002: │ @grafana/prometheus@workspace:packages/grafana-prometheus doesn't provide @testing-library/dom (pe123d), requested by @testing-library/react and other dependencies.
➤ YN0002: │ grafana@workspace:. doesn't provide jspdf (p91d71), requested by @siedlerchr/types-ol-ext.
➤ YN0086: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code.
➤ YN0086: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed in 1s 407ms
➤ YN0000: ┌ Link step
➤ YN0007: │ core-js@npm:3.40.0 must be built because it never has been before or the last one failed
lines 1-75...skipping...
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/31p9dqw9mkbcys3wd0xlnngiwd4n6gb5-source
source root is source
unpackPhase completed in 57 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
wire: github.com/grafana/grafana/pkg/server: wrote /private/tmp/nix-build-grafana-11.6.0.drv-0/source/pkg/server/wire_gen.go
go: downloading github.com/grafana/cue v0.0.0-20230926092038-971951014e3f
go: downloading github.com/grafana/codejen v0.0.4-0.20230321061741-77f656893a3d
go: downloading github.com/grafana/cuetsy v0.1.11
go: downloading github.com/dave/dst v0.27.3
go: downloading github.com/grafana/cog v0.0.18
go: downloading github.com/kr/text v0.2.0
go: downloading github.com/expr-lang/expr v1.17.0
go: downloading github.com/yalue/merged_fs v1.3.0
go: downloading github.com/santhosh-tekuri/jsonschema/v5 v5.3.1
go: downloading golang.org/x/mod v0.22.0
go: downloading github.com/cockroachdb/apd/v2 v2.0.2
go: downloading github.com/mpvl/unique v0.0.0-20150818121801-cbe035fff7de
go: downloading github.com/emicklei/proto v1.13.2
go: downloading github.com/protocolbuffers/txtpbfmt v0.0.0-20220428173112-74888fd59c2b
go: downloading github.com/cockroachdb/apd v1.1.0
go: downloading github.com/golang/glog v1.2.4
'/private/tmp/nix-build-grafana-11.6.0.drv-0/tmp.UYzzck5JNb/.node-gyp/22.14.0/include' -> '/nix/store/2ribxb3gi87gj4331m6k0ydn0z90zfi7-nodejs-22.14.0/include'
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set cacheFolder to '/nix/store/yzw8gqcdgzspqsklc4dirsfby3jsk9vp-grafana-11.6.0-yarn-offline-cache'
➤ YN0000: · Yarn 4.6.0
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed in 0s 318ms
➤ YN0000: ┌ Post-resolution validation
➤ YN0060: │ @grafana/data is listed by your project with version 11.6.0-pre (p18fe6), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/data is listed by your project with version 11.6.0-pre (p26935), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/runtime is listed by your project with version 11.6.0-pre (p007e0), which doesn't satisfy what @grafana/sql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/runtime is listed by your project with version 11.6.0-pre (p1034d), which doesn't satisfy what @grafana/sql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/runtime is listed by your project with version 11.6.0-pre (p6708e), which doesn't satisfy what @grafana/sql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/runtime is listed by your project with version 11.6.0-pre (pd4ce2), which doesn't satisfy what @grafana/sql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/ui is listed by your project with version 11.6.0-pre (p1dfda), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @grafana/ui is listed by your project with version 11.6.0-pre (pc3434), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ @testing-library/dom is listed by your project with version 10.4.0 (p64a44), which doesn't satisfy what testing-library-selector and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ eslint is listed by your project with version 9.19.0 (pa7fd0), which doesn't satisfy what @emotion/eslint-plugin and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ marked is listed by your project with version 15.0.6 (p0def0), which doesn't satisfy what @glideapps/glide-data-grid requests (^4.0.10).
➤ YN0060: │ monaco-editor is listed by your project with version 0.34.1 (p650cc), which doesn't satisfy what @kusto/monaco-kusto requests (~0.46.0).
➤ YN0060: │ monaco-editor is listed by your project with version 0.34.1 (p7caec), which doesn't satisfy what @grafana/monaco-logql requests (~0.32.1).
➤ YN0060: │ monaco-editor is listed by your project with version 0.34.1 (p91be2), which doesn't satisfy what @grafana/monaco-logql and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react is listed by your project with version 18.3.1 (p05c4c), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react is listed by your project with version 18.3.1 (p49274), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react-dom is listed by your project with version 18.3.1 (p9b326), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react-dom is listed by your project with version 18.3.1 (pa4a01), which doesn't satisfy what @grafana/google-sdk and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ react-router-dom is listed by your project with version 5.3.4 (p5e98b), which doesn't satisfy what @grafana/scenes-react and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ rollup is listed by your project with version 4.32.1 (p694e8), which doesn't satisfy what @rollup/pluginutils (via rollup-plugin-sourcemaps) and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ rollup is listed by your project with version 4.32.1 (pbfde0), which doesn't satisfy what @rollup/pluginutils (via rollup-plugin-sourcemaps) and other dependencies request (but they have non-overlapping ranges!).
➤ YN0060: │ rollup is listed by your project with version 4.32.1 (pdf3b2), which doesn't satisfy what @rollup/pluginutils (via rollup-plugin-sourcemaps) and other dependencies request (but they have non-overlapping ranges!).
➤ YN0002: │ @grafana-plugins/grafana-postgresql-datasource@workspace:public/app/plugins/datasource/grafana-postgresql-datasource doesn't provide react-dom (pdd2fa), requested by @grafana/plugin-ui and other dependencies.
➤ YN0002: │ @grafana-plugins/mssql@workspace:public/app/plugins/datasource/mssql doesn't provide react-dom (pfb198), requested by @grafana/plugin-ui and other dependencies.
➤ YN0002: │ @grafana-plugins/mysql@workspace:public/app/plugins/datasource/mysql doesn't provide react-dom (pab173), requested by @grafana/plugin-ui and other dependencies.
➤ YN0002: │ @grafana/eslint-plugin@workspace:packages/grafana-eslint-rules doesn't provide typescript (pd8d33), requested by @typescript-eslint/utils.
➤ YN0002: │ @grafana/flamegraph@workspace:packages/grafana-flamegraph doesn't provide react-dom (p0bf7f), requested by @testing-library/react and other dependencies.
➤ YN0002: │ @grafana/o11y-ds-frontend@workspace:packages/grafana-o11y-ds-frontend doesn't provide react-dom (p13635), requested by @grafana/plugin-ui and other dependencies.
➤ YN0002: │ @grafana/prometheus@workspace:packages/grafana-prometheus [655a6] doesn't provide @lezer/highlight (p546df), requested by @prometheus-io/lezer-promql.
➤ YN0002: │ @grafana/prometheus@workspace:packages/grafana-prometheus [655a6] doesn't provide @testing-library/dom (p9a3ab), requested by @testing-library/react and other dependencies.
➤ YN0002: │ @grafana/prometheus@workspace:packages/grafana-prometheus doesn't provide @lezer/highlight (p539f0), requested by @prometheus-io/lezer-promql.
➤ YN0002: │ @grafana/prometheus@workspace:packages/grafana-prometheus doesn't provide @testing-library/dom (pe123d), requested by @testing-library/react and other dependencies.
➤ YN0002: │ grafana@workspace:. doesn't provide jspdf (p91d71), requested by @siedlerchr/types-ol-ext.
➤ YN0086: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code.
➤ YN0086: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed in 1s 407ms
➤ YN0000: ┌ Link step
➤ YN0007: │ core-js@npm:3.40.0 must be built because it never has been before or the last one failed
➤ YN0007: │ cypress@npm:13.10.0 must be built because it never has been before or the last one failed
➤ YN0007: │ esbuild@npm:0.25.0 must be built because it never has been before or the last one failed
➤ YN0007: │ @swc/core@npm:1.10.12 [492e0] must be built because it never has been before or the last one failed
➤ YN0007: │ msw@npm:2.7.0 [655a6] must be built because it never has been before or the last one failed
➤ YN0007: │ nx@npm:19.8.2 [655a6] must be built because it never has been before or the last one failed
➤ YN0007: │ protobufjs@npm:7.3.2 must be built because it never has been before or the last one failed
➤ YN0007: │ core-js-pure@npm:3.30.2 must be built because it never has been before or the last one failed
➤ YN0007: │ @scarf/scarf@npm:1.4.0 must be built because it never has been before or the last one failed
➤ YN0007: │ @swc/core@npm:1.11.4 [0b972] must be built because it never has been before or the last one failed
➤ YN0007: │ core-js@npm:2.6.12 must be built because it never has been before or the last one failed
➤ YN0007: │ tree-sitter@npm:0.22.1 must be built because it never has been before or the last one failed
➤ YN0007: │ tree-sitter-json@npm:0.24.8 [a1370] must be built because it never has been before or the last one failed
➤ YN0007: │ @tree-sitter-grammars/tree-sitter-yaml@npm:0.7.0 [31506] must be built because it never has been before or the last one failed
➤ YN0000: └ Completed in 1m 29s
➤ YN0000: · Done with warnings in 1m 31s
configurePhase completed in 4 minutes 17 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./pkg/cmd/grafana
Building subPackage ./pkg/cmd/grafana-server
Building subPackage ./pkg/cmd/grafana-cli

 NX   Running target build for project grafana and 12 tasks it depends on:

———————————————————————————————————————————————————————————————————————————————

> nx run @grafana-plugins/zipkin:build

7 assets
828 modules
webpack 5.97.1 compiled successfully in 2603 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run @grafana-plugins/mysql:build

8 assets
1009 modules

WARNING in asset size limit: The following asset(s) exceed the recommended size limit (244 KiB).
This can impact web performance.
Assets: 
  module.js (546 KiB)
  852.js (559 KiB)

WARNING in entrypoint size limit: The following entrypoint(s) combined asset size exceeds the recommended limit (244 KiB). This can impact web performance.
Entrypoints:
  module (546 KiB)
      module.js


webpack 5.97.1 compiled with 2 warnings in 6567 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run @grafana-plugins/grafana-testdata-datasource:build

7 assets
279 modules
webpack 5.97.1 compiled successfully in 1966 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run @grafana-plugins/grafana-azure-monitor-datasource:build

39 assets
3464 modules

WARNING in asset size limit: The following asset(s) exceed the recommended size limit (244 KiB).
This can impact web performance.
Assets: 
  module.js (306 KiB)
  img/azure_monitor_cpu.png (253 KiB)
  img/contoso_loans_grafana_dashboard.png (251 KiB)
  dashboards/adx.json (272 KiB)

WARNING in entrypoint size limit: The following entrypoint(s) combined asset size exceeds the recommended limit (244 KiB). This can impact web performance.
Entrypoints:
  module (306 KiB)
      module.js


WARNING in webpack performance recommendations: 
You can limit the size of your bundles by using import() or require.ensure to lazy load some parts of your application.
For more info visit https://webpack.js.org/guides/code-splitting/

webpack 5.97.1 compiled with 3 warnings in 7744 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run grafana:themes-generate


Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run @grafana-plugins/grafana-pyroscope-datasource:build

6 assets
830 modules
webpack 5.97.1 compiled successfully in 2083 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run @grafana-plugins/grafana-postgresql-datasource:build

8 assets
1019 modules

WARNING in asset size limit: The following asset(s) exceed the recommended size limit (244 KiB).
This can impact web performance.
Assets: 
  module.js (550 KiB)
  852.js (559 KiB)

WARNING in entrypoint size limit: The following entrypoint(s) combined asset size exceeds the recommended limit (244 KiB). This can impact web performance.
Entrypoints:
  module (550 KiB)
      module.js


webpack 5.97.1 compiled with 2 warnings in 6885 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at ChildProcess._handle.onexit (node:internal/child_process:304:5)

> nx run @grafana-plugins/tempo:build

96 assets
3492 modules

WARNING in asset size limit: The following asset(s) exceed the recommended size limit (244 KiB).
This can impact web performance.
Assets: 
  328.js (3.13 MiB)

webpack 5.97.1 compiled with 1 warning in 24060 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run @grafana-plugins/stackdriver:build

21 assets
854 modules
webpack 5.97.1 compiled successfully in 2513 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run @grafana-plugins/jaeger:build

7 assets
876 modules
webpack 5.97.1 compiled successfully in 2819 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run @grafana-plugins/parca:build

6 assets
822 modules
webpack 5.97.1 compiled successfully in 1304 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run @grafana-plugins/mssql:build

8 assets
3539 modules

WARNING in asset size limit: The following asset(s) exceed the recommended size limit (244 KiB).
This can impact web performance.
Assets: 
  module.js (986 KiB)
  329.js (524 KiB)

WARNING in entrypoint size limit: The following entrypoint(s) combined asset size exceeds the recommended limit (244 KiB). This can impact web performance.
Entrypoints:
  module (986 KiB)
      module.js


webpack 5.97.1 compiled with 2 warnings in 10164 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

> nx run grafana:build


^M0%^M^M1% setup before run^M1% setup before run NodeEnvironmentPlugin^M1% setup before run^M2% setup run^M2% setup run webpack-cli^M2% setup run WebpackManifestPlugin^M2% setup run^M4% setup normal module factory^M4% setup normal module factory NormalModuleReplacementPlugin^M4% setup norma>
  assets by chunk 29.9 MiB (id hint: default) 138 assets
  assets by chunk 4.76 MiB (id hint: defaultVendors) 3 assets
  + 194 assets
assets by path static/img/ 1.32 MiB
  assets by chunk 1.11 MiB (auxiliary name: dark) 11 assets
  assets by chunk 141 KiB (auxiliary name: app) 4 assets
  + 3 assets
assets by path *.css 665 KiB
  asset grafana.swagger.4ffa23b5aeeedb24a80a.css 148 KiB [emitted] [immutable] [minimized] (name: swagger)
  asset grafana.geomapPanel.e8fcf24efa68bfb32c1a.css 118 KiB [emitted] [immutable] [minimized] (name: geomapPanel)
  + 13 assets
asset assets-manifest.json 199 KiB [emitted]
asset 5e493d758066ba82f810.wasm 198 KiB [emitted] [immutable] [from: node_modules/@bsull/augurs/outlier_bg.wasm] (auxiliary name: app)
asset ../../manifest.json 24.6 KiB [emitted]
Entrypoint app [big] 8.38 MiB (30.8 MiB) = 9 assets 13 auxiliary assets
Entrypoint swagger [big] 3.43 MiB (9.59 MiB) = 7 assets 6 auxiliary assets
Entrypoint dark 127 KiB (1.18 MiB) = runtime.f41b80de18fa2140a5ea.js 41 KiB grafana.dark.23c5425b7a9e1580d499.css 86 KiB dark.d9196c1e81619cd5ae4f.js 132 bytes 12 auxiliary assets
Entrypoint light 127 KiB (1.18 MiB) = runtime.f41b80de18fa2140a5ea.js 41 KiB grafana.light.7fb85ddc153a7c559092.css 86 KiB light.6f4baca9576edc9c2e5b.js 134 bytes 12 auxiliary assets
orphan modules 36.8 MiB (javascript) 7.56 KiB (css/mini-extract) 1.34 MiB (asset) 2.13 KiB (runtime) [orphan] 9918 modules
runtime modules 159 KiB 569 modules
built modules 70 MiB (javascript) 561 KiB (css/mini-extract) 339 KiB (asset) [built]
  modules by path ./node_modules/ 48.5 MiB (javascript) 380 KiB (css/mini-extract) 198 KiB (asset)
    javascript modules 47.8 MiB 2748 modules
    css modules 380 KiB 96 modules
    + 2 modules
  modules by path ./public/ 17.8 MiB (javascript) 995 bytes (asset) 181 KiB (css/mini-extract) 1187 modules
  modules by path ./packages/ 3.7 MiB (javascript) 140 KiB (asset)
    javascript modules 3.7 MiB 633 modules
    asset modules 140 KiB (asset) 126 bytes (javascript) 3 modules
  fs (ignored) 15 bytes [built] [code generated]
  stream (ignored) 15 bytes [built] [code generated]
  stream (ignored) 15 bytes [built] [code generated]

WARNING in asset size limit: The following asset(s) exceed the recommended size limit (244 KiB).
This can impact web performance.
Assets: 
  static/img/fontawesome-webfont.c1e38fd9.svg (434 KiB)
  app.6c1ae87c633fcb794e2d.js (712 KiB)
  swagger.64c25200d5a721de6de0.js (717 KiB)
  2741.6b13adf55d86cf38bb14.js (265 KiB)
  canvasPanel.f07cf83f4790eee652ec.js (501 KiB)
  visjs-network.5d5d299946a8132bfcdc.js (449 KiB)
  5995.d045fef574e7f15f1a53.js (285 KiB)
  9044.6828399a141c8aca0866.js (758 KiB)
  4064.65041b7746c34408f215.js (436 KiB)
  2150.5b1fd0114f25abb1f209.js (4.5 MiB)
  sql-query-editor.1c2ff498b54ac1b82556.js (531 KiB)
  1183.ba473cecdc00ad0d3b96.js (894 KiB)
  brace.4a68600431dfe2b97207.js (363 KiB)
  7613.6334cff4df12cc157522.js (790 KiB)
  6029.0549a3fcb50e73c4b256.js (400 KiB)
  4315.04038860e30ccfb6f1fb.js (889 KiB)
  78.e23f5de6c80448422166.js (2.81 MiB)
  5683.b8552408670da358f8f5.js (1.08 MiB)
  4541.8faf55a55ecd0249fc9f.js (456 KiB)
  5074.beb40cfcdd8a81f12f35.js (566 KiB)
  7396.833acac010a4c039d0de.js (1.84 MiB)
  8477.e51a71aaaba035ba2657.js (912 KiB)
  8501.3217fca706c74baf8c8c.js (3.33 MiB)
  2886.65e337a883d6488c4cbe.js (389 KiB)
  3520.30f6ae9f0a59430fb8c4.js (7.51 MiB)
  1724.1631657abc526742e8d2.js (614 KiB)
  4348.7fb3e6b67ffa3f77e31f.js (246 KiB)

WARNING in entrypoint size limit: The following entrypoint(s) combined asset size exceeds the recommended limit (244 KiB). This can impact web performance.
Entrypoints:
  app (8.38 MiB)
      runtime.f41b80de18fa2140a5ea.js
      6029.0549a3fcb50e73c4b256.js
      4315.04038860e30ccfb6f1fb.js
      78.e23f5de6c80448422166.js
      7836.7e2f7180984229d69bc9.js
      2041.8a651cec6828c201bd88.js
      8501.3217fca706c74baf8c8c.js
      grafana.app.108c0f6907328b5b2236.css
      app.6c1ae87c633fcb794e2d.js
  swagger (3.43 MiB)
      runtime.f41b80de18fa2140a5ea.js
      6029.0549a3fcb50e73c4b256.js
      4315.04038860e30ccfb6f1fb.js
      5683.b8552408670da358f8f5.js
      7836.7e2f7180984229d69bc9.js
      grafana.swagger.4ffa23b5aeeedb24a80a.css
      swagger.64c25200d5a721de6de0.js


webpack 5.97.1 compiled with 2 warnings in 55792 ms
Unable to get machineId. Error: Error while obtaining machine id: Error: Command failed: ioreg -rd1 -c IOPlatformExpertDevice
/bin/sh: ioreg: command not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12)

———————————————————————————————————————————————————————————————————————————————

 NX   Successfully ran target build for project grafana and 12 tasks it depends on


bundled plugins are no longer supported
buildPhase completed in 3 minutes 48 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        /private/tmp/nix-build-grafana-11.6.0.drv-0/go/pkg/mod/modernc.org/libc@v1.61.13/honnef.co/go/netdb/netdb.go:700 +0x648
FAIL    github.com/grafana/grafana/pkg/cmd/grafana      2.479s
FAIL
```
