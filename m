From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1password: startup screen appears blank due to Skia shader issues
Date: Mon, 01 Jan 2024 10:05:51 +0000
Message-ID: <278040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278040
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Startup screen appears blank and prevents users from logging in.
![image](https://github.com/NixOS/nixpkgs/assets/22406910/a8153b24-5efe-4fac-846b-520f412e1ffe)

Logs appear to be normal until the render loop, when it just spams errors on all kinds of different shaders in Skia:
```
INFO  2024-01-01T09:54:53.784 ThreadId(18) [client:typescript] Client starting.
[40835:0101/105453.824970:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[40835:0101/105453.825004:ERROR:select_file_dialog_linux_portal.cc(274)] Failed to read portal version property
INFO  2024-01-01T09:54:53.831 ThreadId(18) [1P:op-localization/src/lib.rs:227] system locale detected as 'en-US'
INFO  2024-01-01T09:54:53.831 ThreadId(18) [1P:op-localization/src/lib.rs:253] selected translations for EN_US based on detected locale en-US
INFO  2024-01-01T09:54:53.831 ThreadId(18) [status:op-app/src/app.rs:560] App::new(1Password for Linux/81020036 (EN_US), /home/$USER/.config/1Password/1password.sqlite, /home/$USER/.config/1Password/1password_resources.sqlite)
INFO  2024-01-01T09:54:53.833 ThreadId(18) [1P:data/op-db/src/core_db/db.rs:440] Table Integrity Check Succeeded
INFO  2024-01-01T09:54:53.833 ThreadId(18) [1P:data/op-db/src/core_db/db.rs:456] DB Integrity Check Succeeded
INFO  2024-01-01T09:54:53.833 ThreadId(18) [1P:data/op-db/src/core_db/db.rs:125] Starting DB at version: 30
INFO  2024-01-01T09:54:53.833 ThreadId(18) [1P:data/op-db/src/resources_db/db.rs:262] Resources Table Integrity Check Succeeded
INFO  2024-01-01T09:54:53.833 ThreadId(18) [1P:data/op-db/src/resources_db/db.rs:273] Resources DB Integrity Check Succeeded
INFO  2024-01-01T09:54:53.833 ThreadId(18) [1P:data/op-db/src/resources_db/db.rs:120] Starting Resources DB at version: 1
INFO  2024-01-01T09:54:53.834 ThreadId(18) [1P:ssh/op-ssh-config/src/lib.rs:307] agent configured
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-native-core-integration/src/lib.rs:329] Starting IPC listener on 1Password-BrowserSupport
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-native-core-integration/src/lib.rs:341] Active native core integration is awaiting messages
[40835:0101/105453.835613:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.portal.Settings.Read: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:68] Created NMH manifest at /home/$USER/.config/google-chrome/NativeMessagingHosts/com.1password.1password.json
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:68] Created NMH manifest at /home/$USER/.config/google-chrome-beta/NativeMessagingHosts/com.1password.1password.json
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:68] Created NMH manifest at /home/$USER/.config/google-chrome-unstable/NativeMessagingHosts/com.1password.1password.json
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:68] Created NMH manifest at /home/$USER/.config/chromium/NativeMessagingHosts/com.1password.1password.json
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:68] Created NMH manifest at /home/$USER/.config/microsoft-edge-dev/NativeMessagingHosts/com.1password.1password.json
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:68] Created NMH manifest at /home/$USER/.config/BraveSoftware/Brave-Browser/NativeMessagingHosts/com.1password.1password.json
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:68] Created NMH manifest at /home/$USER/.config/vivaldi/NativeMessagingHosts/com.1password.1password.json
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:68] Created NMH manifest at /home/$USER/.config/vivaldi-snapshot/NativeMessagingHosts/com.1password.1password.json
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:68] Created NMH manifest at /home/$USER/.mozilla/native-messaging-hosts/com.1password.1password.json
INFO  2024-01-01T09:54:53.835 tokio-runtime-worker(ThreadId(10)) [1P:native-messaging/op-nm-installer/src/nix_utils.rs:83] Successfully installed all native messaging manifests.
INFO  2024-01-01T09:54:53.836 tokio-runtime-worker(ThreadId(8)) [1P:ssh/op-agent-controller/src/desktop.rs:609] SSH Agent has started.
INFO  2024-01-01T09:54:53.836 tokio-runtime-worker(ThreadId(8)) [1P:ssh/op-agent-controller/src/desktop.rs:438] Starting filesystem watcher for SSH agent configuration directories...
[1;38;5;196mERROR[0m [1;38;5;196m2024-01-01T09:54:53.836[0m tokio-runtime-worker(ThreadId(8)) [1P:/builds/dev/core/core/ssh/op-agent-controller/src/desktop.rs:439] [1;38;5;196mIo(Os { code: 2, kind: NotFound, message: "No such file or directory" })[0m
INFO  2024-01-01T09:54:54.136 tokio-runtime-worker(ThreadId(8)) [1P:op-app/src/app/backend/lock_screen.rs:92] System unlock is enabled: true
[1;38;5;208mWARN[0m  [1;38;5;208m2024-01-01T09:54:54.139[0m tokio-runtime-worker(ThreadId(19)) [1P:foundation/op-linux/src/kernel_keyring.rs:840] [1;38;5;208mfailed to initialize keyring helper, its functionality will be unavailable: Io(Error { kind: UnexpectedEof, message: "failed to fill whole buffer" })[0m
INFO  2024-01-01T09:54:54.139 tokio-runtime-worker(ThreadId(10)) [1P:op-app/src/app/backend/lock_screen.rs:117] Sys auth status NotSetup
```
The looping error: (shader code varies)
```
[40886:0101/105454.150198:ERROR:shared_context_state.cc(83)] Skia shader compilation error
------------------------
// Vertex SKSL
#extension GL_NV_shader_noperspective_interpolation: require
uniform float4 sk_RTAdjust;uniform float2 uAtlasSizeInv_S0;in float2 inPosition;in half4 inColor;in ushort2 inTextureCoords;noperspective out float2 vTextureCoords_S0;flat out float vTexIndex_S0;noperspective out half4 vinColor_S0;void main() {// Primitive Processor BitmapText
int texIdx = 0;float2 unormTexCoords = float2(inTextureCoords.x, inTextureCoords.y);vTextureCoords_S0 = unormTexCoords * uAtlasSizeInv_S0;vTexIndex_S0 = float(texIdx);vinColor_S0 = inColor;float2 _tmp_1_inPosition = inPosition;sk_Position = inPosition.xy01;}
// Fragment SKSL
#extension GL_NV_shader_noperspective_interpolation: require
uniform sampler2D uTextureSampler_0_S0;
noperspective in float2 vTextureCoords_S0;flat in float vTexIndex_S0;noperspective in half4 vinColor_S0;void main() {// Stage 0, BitmapText
half4 outputColor_S0;outputColor_S0 = vinColor_S0;half4 texColor;{ texColor = sample(uTextureSampler_0_S0, vTextureCoords_S0).rrrr; }half4 outputCoverage_S0 = texColor;{ // Xfer Processor: Porter Duff
sk_FragColor = outputColor_S0 * outputCoverage_S0;}}
// Vertex GLSL
#version 300 es

#extension GL_NV_shader_noperspective_interpolation : require
precision mediump float;
precision mediump sampler2D;
uniform highp vec4 sk_RTAdjust;
uniform highp vec2 uAtlasSizeInv_S0;
in highp vec2 inPosition;
in mediump vec4 inColor;
in mediump uvec2 inTextureCoords;
noperspective out highp vec2 vTextureCoords_S0;
flat out highp float vTexIndex_S0;
noperspective out mediump vec4 vinColor_S0;
void main() {
    highp int texIdx = 0;
    highp vec2 unormTexCoords = vec2(float(inTextureCoords.x), float(inTextureCoords.y));
    vTextureCoords_S0 = unormTexCoords * uAtlasSizeInv_S0;
    vTexIndex_S0 = float(texIdx);
    vinColor_S0 = inColor;
    gl_Position = vec4(inPosition, 0.0, 1.0);
    gl_Position = vec4(gl_Position.xy * sk_RTAdjust.xz + gl_Position.ww * sk_RTAdjust.yw, 0.0, gl_Position.w);
}

// Fragment GLSL
#version 300 es

#extension GL_NV_shader_noperspective_interpolation : require
precision mediump float;
precision mediump sampler2D;
out mediump vec4 sk_FragColor;
uniform sampler2D uTextureSampler_0_S0;
noperspective in highp vec2 vTextureCoords_S0;
flat in highp float vTexIndex_S0;
noperspective in mediump vec4 vinColor_S0;
void main() {
    mediump vec4 outputColor_S0 = vinColor_S0;
    mediump vec4 texColor = texture(uTextureSampler_0_S0, vTextureCoords_S0, -0.5).xxxx;
    mediump vec4 outputCoverage_S0 = texColor;
    {
        sk_FragColor = outputColor_S0 * outputCoverage_S0;
    }
}
```

Appears to be related to #244742 and #270699

### Steps To Reproduce
Steps to reproduce the behavior:
1 Run `1password`
2. Et voilà

### Expected behavior
Normal startup screen should greet the user and well, ask them to input their password to unlock 1Password. Like this: (screenshot obtained with `--disable-gpu`)
![image](https://github.com/NixOS/nixpkgs/assets/22406910/44b6be91-5e30-42d4-83db-2c6f21779694)

### Additional context
Deleting the GPU cache did NOT appear to fix the problem — however, running 1Pass with `--disable-gpu` did work.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05.20231227.cfc3698`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lf2dq57rqn8d03ybrxxi6l8gg27a4av0-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278040
