From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjolnir: 1.9.2 -> 1.10.0, add RossComputerGuy as maintainer
Date: Sat, 24 May 2025 06:14:52 +0000
Message-ID: <410414.patch.8e6dc4411612@nixpkgs.nixlore.dev>
In-Reply-To: <410414@nixpkgs.nixlore.dev>
References: <410414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410414/commits/8e6dc441161232197eaa1e815a7394bbffde1df4
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mjolnir/001-disable-nsfwprotection.patch  | 246 ------------------
 pkgs/by-name/mj/mjolnir/package.nix           |  62 ++++-
 2 files changed, 53 insertions(+), 255 deletions(-)
 delete mode 100644 pkgs/by-name/mj/mjolnir/001-disable-nsfwprotection.patch

diff --git a/pkgs/by-name/mj/mjolnir/001-disable-nsfwprotection.patch b/pkgs/by-name/mj/mjolnir/001-disable-nsfwprotection.patch
deleted file mode 100644
index 2566f65b1d1b..000000000000
--- a/pkgs/by-name/mj/mjolnir/001-disable-nsfwprotection.patch
+++ /dev/null
@@ -1,246 +0,0 @@
-diff --git a/src/protections/NsfwProtection.ts b/src/protections/NsfwProtection.ts
-deleted file mode 100644
-index a6f45b2..0000000
---- a/src/protections/NsfwProtection.ts
-+++ /dev/null
-@@ -1,115 +0,0 @@
--/*
--Copyright 2024 The Matrix.org Foundation C.I.C.
--
--Licensed under the Apache License, Version 2.0 (the "License");
--you may not use this file except in compliance with the License.
--You may obtain a copy of the License at
--
--    http://www.apache.org/licenses/LICENSE-2.0
--
--Unless required by applicable law or agreed to in writing, software
--distributed under the License is distributed on an "AS IS" BASIS,
--WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
--See the License for the specific language governing permissions and
--limitations under the License.
--*/
--
--import { Protection } from "./IProtection";
--import { Mjolnir } from "../Mjolnir";
--import * as nsfw from "nsfwjs";
--import { LogLevel, LogService } from "@vector-im/matrix-bot-sdk";
--import { node } from "@tensorflow/tfjs-node";
--
--export class NsfwProtection extends Protection {
--    settings = {};
--    // @ts-ignore
--    private model: any;
--
--    constructor() {
--        super();
--    }
--
--    async initialize() {
--        this.model = await nsfw.load();
--    }
--
--    public get name(): string {
--        return "NsfwProtection";
--    }
--
--    public get description(): string {
--        return (
--            "Scans all images sent into a protected room to determine if the image is " +
--            "NSFW. If it is, the image will automatically be redacted."
--        );
--    }
--
--    public async handleEvent(mjolnir: Mjolnir, roomId: string, event: any): Promise<any> {
--        if (event["type"] === "m.room.message") {
--            let content = JSON.stringify(event["content"]);
--            if (!content.toLowerCase().includes("mxc")) {
--                return;
--            }
--            // try and grab a human-readable alias for more helpful management room output
--            const maybeAlias = await mjolnir.client.getPublishedAlias(roomId);
--            const room = maybeAlias ? maybeAlias : roomId;
--
--            const mxcs = content.match(/(mxc?:\/\/[^\s'"]+)/gim);
--            if (!mxcs) {
--                //something's gone wrong with the regex
--                await mjolnir.managementRoomOutput.logMessage(
--                    LogLevel.ERROR,
--                    "NSFWProtection",
--                    `Unable to find any mxcs in  ${event["event_id"]} in ${room}`,
--                );
--                return;
--            }
--
--            // @ts-ignore - see null check immediately above
--            for (const mxc of mxcs) {
--                const image = await mjolnir.client.downloadContent(mxc);
--
--                let decodedImage;
--                try {
--                    decodedImage = await node.decodeImage(image.data, 3);
--                } catch (e) {
--                    LogService.error("NsfwProtection", `There was an error processing an image: ${e}`);
--                    continue;
--                }
--
--                const predictions = await this.model.classify(decodedImage);
--
--                for (const prediction of predictions) {
--                    if (["Hentai", "Porn"].includes(prediction["className"])) {
--                        if (prediction["probability"] > mjolnir.config.nsfwSensitivity) {
--                            try {
--                                await mjolnir.client.redactEvent(roomId, event["event_id"]);
--                            } catch (err) {
--                                await mjolnir.managementRoomOutput.logMessage(
--                                    LogLevel.ERROR,
--                                    "NSFWProtection",
--                                    `There was an error redacting ${event["event_id"]} in ${room}: ${err}`,
--                                );
--                            }
--                            let eventId = event["event_id"];
--                            let body = `Redacted an image in ${room} ${eventId}`;
--                            let formatted_body = `<details>
--                                                  <summary>Redacted an image in ${room}</summary>
--                                                  <pre>${eventId}</pre>  <pre>${room}</pre>
--                                                  </details>`;
--                            const msg = {
--                                msgtype: "m.notice",
--                                body: body,
--                                format: "org.matrix.custom.html",
--                                formatted_body: formatted_body,
--                            };
--                            await mjolnir.client.sendMessage(mjolnir.managementRoomId, msg);
--                            break;
--                        }
--                    }
--                }
--                decodedImage.dispose();
--            }
--        }
--    }
--}
-diff --git a/src/protections/ProtectionManager.ts b/src/protections/ProtectionManager.ts
-index 485f05e..6ffb0d1 100644
---- a/src/protections/ProtectionManager.ts
-+++ b/src/protections/ProtectionManager.ts
-@@ -31,7 +31,6 @@ import { htmlEscape } from "../utils";
- import { ERROR_KIND_FATAL, ERROR_KIND_PERMISSION } from "../ErrorCache";
- import { RoomUpdateError } from "../models/RoomUpdateError";
- import { LocalAbuseReports } from "./LocalAbuseReports";
--import { NsfwProtection } from "./NsfwProtection";
- import { MentionSpam } from "./MentionSpam";
- 
- const PROTECTIONS: Protection[] = [
-@@ -44,7 +43,6 @@ const PROTECTIONS: Protection[] = [
-     new DetectFederationLag(),
-     new JoinWaveShortCircuit(),
-     new LocalAbuseReports(),
--    new NsfwProtection(),
-     new MentionSpam(),
- ];
- 
-@@ -106,9 +104,6 @@ export class ProtectionManager {
-             protection.settings[key].setValue(value);
-         }
-         if (protection.enabled) {
--            if (protection.name === "NsfwProtection") {
--                (protection as NsfwProtection).initialize();
--            }
-             for (let roomId of this.mjolnir.protectedRoomsTracker.getProtectedRooms()) {
-                 await protection.startProtectingRoom(this.mjolnir, roomId);
-             }
-diff --git a/test/integration/nsfwProtectionTest.ts b/test/integration/nsfwProtectionTest.ts
-deleted file mode 100644
-index ed215e0..0000000
---- a/test/integration/nsfwProtectionTest.ts
-+++ /dev/null
-@@ -1,89 +0,0 @@
--import { newTestUser } from "./clientHelper";
--
--import { MatrixClient } from "@vector-im/matrix-bot-sdk";
--import { getFirstReaction } from "./commands/commandUtils";
--import { strict as assert } from "assert";
--import { readFileSync } from "fs";
--
--describe("Test: NSFW protection", function () {
--    let client: MatrixClient;
--    let room: string;
--    this.beforeEach(async function () {
--        client = await newTestUser(this.config.homeserverUrl, { name: { contains: "nsfw-protection" } });
--        await client.start();
--        const mjolnirId = await this.mjolnir.client.getUserId();
--        room = await client.createRoom({ invite: [mjolnirId] });
--        await client.joinRoom(room);
--        await client.joinRoom(this.config.managementRoom);
--        await client.setUserPowerLevel(mjolnirId, room, 100);
--    });
--    this.afterEach(async function () {
--        await client.stop();
--    });
--
--    function delay(ms: number) {
--        return new Promise((resolve) => setTimeout(resolve, ms));
--    }
--
--    it("Nsfw protection doesn't redact sfw images", async function () {
--        this.timeout(20000);
--
--        await client.sendMessage(this.mjolnir.managementRoomId, {
--            msgtype: "m.text",
--            body: `!mjolnir rooms add ${room}`,
--        });
--        await getFirstReaction(client, this.mjolnir.managementRoomId, "✅", async () => {
--            return await client.sendMessage(this.mjolnir.managementRoomId, {
--                msgtype: "m.text",
--                body: `!mjolnir enable NsfwProtection`,
--            });
--        });
--
--        const data = readFileSync("test_tree.jpg");
--        const mxc = await client.uploadContent(data, "image/png");
--        let content = { msgtype: "m.image", body: "test.jpeg", url: mxc };
--        let imageMessage = await client.sendMessage(room, content);
--
--        await delay(500);
--        let processedImage = await client.getEvent(room, imageMessage);
--        assert.equal(Object.keys(processedImage.content).length, 3, "This event should not have been redacted");
--    });
--
--    it("Nsfw protection redacts nsfw images", async function () {
--        this.timeout(20000);
--        // dial the sensitivity on the protection way up so that all images are flagged as NSFW
--        this.mjolnir.config.nsfwSensitivity = 0.0;
--
--        await client.sendMessage(this.mjolnir.managementRoomId, {
--            msgtype: "m.text",
--            body: `!mjolnir rooms add ${room}`,
--        });
--        await getFirstReaction(client, this.mjolnir.managementRoomId, "✅", async () => {
--            return await client.sendMessage(this.mjolnir.managementRoomId, {
--                msgtype: "m.text",
--                body: `!mjolnir enable NsfwProtection`,
--            });
--        });
--
--        const data = readFileSync("test_tree.jpg");
--        const mxc = await client.uploadContent(data, "image/png");
--        let content = { msgtype: "m.image", body: "test.jpeg", url: mxc };
--        let imageMessage = await client.sendMessage(room, content);
--
--        let formatted_body = `<img src=${mxc} />`;
--        let htmlContent = {
--            msgtype: "m.image",
--            body: formatted_body,
--            format: "org.matrix.custom.html",
--            formatted_body: formatted_body,
--        };
--        let htmlMessage = await client.sendMessage(room, htmlContent);
--
--        await delay(500);
--        let processedImage = await client.getEvent(room, imageMessage);
--        assert.equal(Object.keys(processedImage.content).length, 0, "This event should have been redacted");
--
--        let processedHtml = await client.getEvent(room, htmlMessage);
--        assert.equal(Object.keys(processedHtml.content).length, 0, "This html image event should have been redacted");
--    });
--});
diff --git a/pkgs/by-name/mj/mjolnir/package.nix b/pkgs/by-name/mj/mjolnir/package.nix
index 7f97fc48f1b0..451beb96109b 100644
--- a/pkgs/by-name/mj/mjolnir/package.nix
+++ b/pkgs/by-name/mj/mjolnir/package.nix
@@ -1,52 +1,92 @@
 {
   lib,
   stdenv,
+  autoPatchelfHook,
   yarnConfigHook,
   yarnBuildHook,
   yarnInstallHook,
   nodejs,
   fetchFromGitHub,
+  fetchurl,
   fetchYarnDeps,
   matrix-sdk-crypto-nodejs,
   makeWrapper,
   nixosTests,
+  node-pre-gyp,
+  node-gyp,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mjolnir";
-  version = "1.9.2";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "mjolnir";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OxHnCMP6IP0EaAs4YQgmV04tq6IdAYmKQX8O9Q48CPk=";
+    hash = "sha256-xc/vrBL1rqgB69NqkEmUg7YMX4EZRFrRNPrWA7euaXU=";
   };
 
-  patches = [
-    # TODO: Fix tfjs-node dependency
-    ./001-disable-nsfwprotection.patch
-  ];
-
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-1V7ooONt9j+4hk/3w6Dsv/SdWwa1xsLk97EwhuPegNo=";
+    hash = "sha256-qaPbSnVcrSjKz7PNG/5257cme+9iSKFYuALKGb8RZ5o=";
   };
 
+  tfjsNative =
+    {
+      aarch64-linux = fetchurl {
+        url = "https://storage.googleapis.com/tf-builds/libtensorflow_r2_7_linux_arm64.tar.gz";
+        hash = "sha256-k5XR/zn1toR/USHmef9OWZ3HBhoqf4fOrAYceOkI5uM=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "https://storage.googleapis.com/tf-builds/libtensorflow_r2_7_darwin_arm64_cpu.tar.gz";
+        hash = "sha256-E6siuX4q8G5DGq63tC+4mYGWXdAaoW2gNdghCqQYPXk=";
+      };
+      x86_64-linux = fetchurl {
+        url = "https://storage.googleapis.com/tensorflow/libtensorflow/libtensorflow-cpu-linux-x86_64-2.9.1.tar.gz";
+        hash = "sha256-f1ENJUbj214QsdEZRjaJAD1YeEKJKtPJW8pRz4KCAXM=";
+      };
+      x86_64-darwin = fetchurl {
+        url = "https://storage.googleapis.com/tensorflow/libtensorflow/libtensorflow-cpu-darwin-x86_64-2.9.1.tar.gz";
+        hash = "sha256-Vvg9MyC6D2mqr9bAWGReG3+8dfuaP8Nta+mN4SkcoiY=";
+      };
+    }
+    ."${stdenv.hostPlatform.system}"
+      or (throw "Missing tfjs support for ${stdenv.hostPlatform.system}");
+
   nativeBuildInputs = [
+    autoPatchelfHook
     yarnConfigHook
     yarnBuildHook
     yarnInstallHook
     nodejs
     makeWrapper
+    node-pre-gyp
+    node-gyp
+    python3
+  ];
+
+  buildInputs = [
+    # Provide libstdc++
+    stdenv.cc.cc
   ];
 
   postInstall = ''
     cp -r lib/* $out/lib/node_modules/mjolnir/lib/
+    ls node_modules/@tensorflow/tfjs-node
 
     rm -rf $out/lib/node_modules/mjolnir/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
     ln -s ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs $out/lib/node_modules/mjolnir/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
 
+    mkdir $out/lib/node_modules/mjolnir/node_modules/@tensorflow/tfjs-node/deps
+    tar -xvf $tfjsNative -C $out/lib/node_modules/mjolnir/node_modules/@tensorflow/tfjs-node/deps
+
+    cd $out/lib/node_modules/mjolnir/node_modules/@tensorflow/tfjs-node
+    export CPPFLAGS="-I${lib.getDev nodejs}/include/node -Ideps/include"
+    node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}
+    rm -rf $out/lib/node_modules/mjolnir/node_modules/@tensorflow/tfjs-node/build-tmp-napi-v8
+
     makeWrapper ${nodejs}/bin/node "$out/bin/mjolnir" \
       --add-flags "$out/lib/node_modules/mjolnir/lib/index.js"
   '';
@@ -75,7 +115,11 @@ stdenv.mkDerivation (finalAttrs: {
       uses across an entire homeserver.
     '';
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = with lib.maintainers; [
+      jojosch
+      RossComputerGuy
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "mjolnir";
   };
 })
