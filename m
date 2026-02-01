From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Sun, 01 Feb 2026 09:48:59 +0000
Message-ID: <343210.c3830745160@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3830745160
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is how I am currently vendoring the source. The current hook symlinks packages into `.build/checkouts`, but SwiftPM 6 tries to refresh them anyway. It doesn’t fail now, but I don’t want to rely on that behavior not changing. If we flag a package as “edited”, SwiftPM uses whatever source is in `Packages/<dependency name>`. I expect whatever we do for prebuilts be similar (except in the `prebuilts` list) plus whatever (if any) patches to SwiftPM required.
>
> swiftpmUnpackDeps() {
>     echo "Unpacking SwiftPM dependencies"
>     mkdir -p "$NIX_BUILD_TOP/$sourceRoot/.build"
>     for dep in "${!swiftpmDeps[@]}"; do
>         packageName=$(basename "$dep" .git)
>         mkdir -p "$NIX_BUILD_TOP/$sourceRoot/Packages"
>         ln -s "${swiftpmDeps[$dep]}" "$NIX_BUILD_TOP/$sourceRoot/Packages/$packageName"
>         echo "{\"identity\": \"$packageName\", \"kind\": \"remoteSourceControl\", \"location\": \"$dep\"}"
>     done | @jq@ --slurp '
>         {
>             "object": {
>                 "artifacts": [ ],
>                 "dependencies": [ .[] |
>                     {
>                         "basedOn": null,
>                         "packageRef": {
>                             "identity": .identity,
>                             "kind": .kind,
>                             "location": .location,
>                             "name": .identity
>                         },
>                         "state": {
>                             "name": "edited",
>                             "path": null
>                         },
>                         "subpath": .identity
>                     }
>                 ],
>                 "prebuilts": [ ],
>             },
>             "version": 7
>         }
>     ' > "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json"
> }
> One of the changes I’ve made is to create a `swiftPackages` package set that is analogous to `pythonPackages` and other language package sets (and AFAIK what people would like to do for Rust). This was done to allow us to patch package sources and have that patched source used consistently throughout nixpkgs.
>
> When you package a Swift application, you just add its dependencies (e.g., `swift-argument-parser`) to the derivation’s `buildInputs`, and that’s it. The hook takes care of setting up the vendoring. If you _really_ need to pin versions, that will be possible. `swiftpm2nix` will remain for out of tree users and be refactored to work with this change.

@reckenrode Just trying to package aerospace https://github.com/nikitabobko/AeroSpace with this from your `swift-update-mk2` branch. I'm using `mkSwiftPackage` and putting dependencies in `buildInputs`. I can see that `workspace-state.json` is created, yet nothing is symlinked into `.build/checkouts` and finally this fails as swift seems to be trying to pull the dependencies from their repositories in the nix sandbox (as part of locking the deps?). Is this expected? Probably missing something, as I'm not a `swift` expert ...
I did a manual `swift package resolve` in a git checkout of Aerospace and didn't spot any major differences between the workspace.jsons (the one from the local checkout and the one created by your new hook).
