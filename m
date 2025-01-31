From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: envision: Cannot build any profile outside of WiVRn
Date: Fri, 31 Jan 2025 11:15:30 +0000
Message-ID: <378252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378252
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I cannot build any profile outside of WiVRn, because I get an error, that the required dependency `mesa-common-dev` is missing.

### Steps to reproduce

Open envision, ensure you don't have WiVRn selected and click Build Profile

### Expected behaviour

The profile builds without issue

### Screenshots

![Image](https://github.com/user-attachments/assets/a15632e5-736f-4d39-a125-570a00d9354c)

### Relevant log output

```console
(envision:125592): Adwaita-WARNING **: 12:20:15.990: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
  2025-01-31T11:20:16.427923Z  WARN envision::ui::main_view: nosuid detection: could not get stat on path /home/user/.local/share/envision/prefixes/lighthouse_default
    at src/ui/main_view.rs:393

  2025-01-31T11:20:16.433397Z  WARN envision::ui::main_view: nosuid detection: could not get stat on path /home/user/.local/share/envision/prefixes/lighthouse_default
    at src/ui/main_view.rs:393
    in relm4::component::r#async::builder::update_with_view with input: UpdateSelectedProfile(Profile { uuid: "lighthouse-default", name: "Lighthouse Driver - Envision Default", xrservice_type: Monado, xrservice_path: "/home/user/.local/share/envision/monado", xrservice_repo: None, xrservice_branch: None, xrservice_cmake_flags: {}, opencomposite_path: "/home/user/.local/share/envision/e6a11d6e-bb9c-48e3-9df1-5a97ab2f3bda/opencomposite", opencomposite_repo: None, opencomposite_branch: None, ovr_comp: ProfileOvrCompatibilityModule { mod_type: Opencomposite, repo: None, branch: None, path: "/home/user/.local/share/envision/opencomposite" }, features: ProfileFeatures { libsurvive: ProfileFeature { feature_type: Libsurvive, enabled: false, path: None, repo: None, branch: None }, basalt: ProfileFeature { feature_type: Basalt, enabled: false, path: None, repo: None, branch: None }, openhmd: ProfileFeature { feature_type: OpenHmd, enabled: false, path: None, repo: None, branch: None }, mercury_enabled: false }, environment: {"XRT_DEBUG_GUI": "1", "U_PACING_APP_USE_MIN_FRAME_PERIOD": "1", "LD_LIBRARY_PATH": "/home/user/.local/share/envision/prefixes/lighthouse_default/lib:/home/user/.local/share/envision/prefixes/lighthouse_default/lib64", "XRT_COMPOSITOR_COMPUTE": "1", "XRT_CURATED_GUI": "1", "XRT_JSON_LOG": "1", "XRT_COMPOSITOR_SCALE_PERCENTAGE": "140"}, prefix: "/home/user/.local/share/envision/prefixes/lighthouse_default", can_be_built: true, editable: false, pull_on_build: true, lighthouse_driver: SteamVR, xrservice_launch_options: "", autostart_command: None, skip_dependency_check: false }), component: "envision::ui::main_view::MainView", id: "0x7fff2df15ee8"


(envision:125592): Gdk-WARNING **: 12:20:16.821: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (32) not an integer multiple of theme size (24)
  2025-01-31T11:20:18.168813Z ERROR envision::util::file_utils: failed to remove path /home/user/.local/share/envision/monado/build
    at src/util/file_utils.rs:102
    in relm4::component::r#async::builder::update_with_view with input: BuildProfile(true), component: "envision::ui::app::App", id: "0x7fff2df157b0"

  2025-01-31T11:20:18.168872Z ERROR envision::util::file_utils: failed to remove path /home/user/.local/share/envision/opencomposite/build
    at src/util/file_utils.rs:102
    in relm4::component::r#async::builder::update_with_view with input: BuildProfile(true), component: "envision::ui::app::App", id: "0x7fff2df157b0"


(envision:125592): Gdk-WARNING **: 12:20:19.982: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (32) not an integer multiple of theme size (24)

(envision:125592): Gdk-WARNING **: 12:20:20.284: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (32) not an integer multiple of theme size (24)

(envision:125592): Gdk-WARNING **: 12:20:20.284: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (32) not an integer multiple of theme size (24)

(envision:125592): Gdk-WARNING **: 12:20:20.284: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (32) not an integer multiple of theme size (24)

(envision:125592): Gdk-WARNING **: 12:20:20.301: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (32) not an integer multiple of theme size (24)

(envision:125592): Gdk-WARNING **: 12:20:20.396: ../gdk/wayland/gdkcursor-wayland.c:210 cursor image size (32) not an integer multiple of theme size (24)
  2025-01-31T11:20:21.049564Z  INFO envision::file_builders::active_runtime_json: no current active_runtime.json to remove
    at src/file_builders/active_runtime_json.rs:138

  2025-01-31T11:20:21.051906Z  INFO envision::file_builders::active_runtime_json: active_runtime.json.envision.bak does not exist, nothing to restore
    at src/file_builders/active_runtime_json.rs:155

```

### Additional context

My nixos is on 24.11, but I am using unstable's envision.
I am aware, that 24.11's envision has more problems.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.65-rt47, NixOS, 24.11 (Vicuna), 24.11.20250128.2b4230b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/kk716acdv77mkpdmiv83apbamz639xia-source`


### Notify maintainers

@Pandapip1
@Scrumplex

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378252
