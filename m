From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Mon, 13 Jan 2025 14:17:36 +0000
Message-ID: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When web_viewer is compiled, the wasm webviewer first needs to be built
If this doesn't exist, the build will fail. More information: https://github.com/rerun-io/rerun/issues/6028
The command is taken from https://github.com/rerun-io/rerun/blob/dd025f1384f9944d785d0fb75ca4ca1cd1792f17/pixi.toml#L198C72-L198C187
Note that cargoBuildFeatures reference what buildFeatures is set to in stdenv.mkDerivation,
so that user can easily create an overlay to set cargoBuildFeatures to what he needs.

This PR also introduce overwritable `buildWebViewerFeatures` that is an array of string:
```
buildWebViewerFeatures ? [
    "grpc"
    "map_view"
  ],
```

So you can control which features are used for the web viewer wasm build

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373461
base-commit: 852ff1d9e153d8875a83602e03fdef8a63f0ecf8
