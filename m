From: "Silverdev2482" <Silverdev2482@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireplumber: Pipewire modules in context.modules are not found
Date: Mon, 05 May 2025 23:13:53 +0000
Message-ID: <404511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404511
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Pipewire modules in context.modules in the wireplumber configuration do not load, where they do with the exact same syntax in the pipewire configuration.

### Steps to reproduce

I have a file to configure a ROC sink in my pipewire directory.
`~/.config/pipewire/pipewire.conf.d/roc-sink.conf`
```
context.modules = [
  {
    name = libpipewire-module-roc-sink
    args = {
      fec.code = rs8m
      remote.ip = 127.0.0.1
      remote.source.port = 10001
      remote.repair.port = 10002
      sink.name = "Roc Sink"
      sink.props = {
         node.name = "roc-sink"
          media.class = "Stream/Input/Audio"
      }
    }
  }
]
```
And it is working, however when I move this file to the wireplumber directory, at `~/.config/wireplumber/wireplumber.conf.d/roc-sink.conf` I get an error, and the sink is not created. I believe according to the  [wireplumber documentation](https://pipewire.pages.freedesktop.org/wireplumber/daemon/configuration/conf_file.html), that wireplumber should be able to pass these modules to pipewire to load them in the same way.

### Expected behaviour

Module is correctly loaded, resulting in the creation of a sink.

### Screenshots

_No response_

### Relevant log output
```console
[silverdev2482@T14G2:~/.config]$ systemctl --user stop wireplumber.service 

[silverdev2482@T14G2:~/.config]$ wireplumber
E 18:07:09.914192          pw.stream ../src/pipewire/stream.c:2127:pw_stream_connect: 0x29709320: no adapter factory found
E 18:07:09.914245          pw.stream ../src/pipewire/stream.c:2179:pw_stream_connect: 0x29709320: can't make node: No such file or directory
E 18:07:09.914850            default ../lib/wp/private/parse-conf-section.c:62:load_module: 0x296a53c0: could not load mandatory module "libpipewire-module-roc-sink": No such file or directory
E 18:07:09.914874            wp-conf ../lib/wp/conf.c:599:wp_conf_parse_pw_context_sections: <WpConf:0x29678f10> failed to parse pw_context sections: No such file or directory
N 18:07:09.915608 wp-internal-comp-l ../lib/wp/private/internal-comp-loader.c:945:wp_internal_comp_loader_load: Loading profile 'main'
N 18:07:09.969211          wp-device ../lib/wp/device.c:710:wp_spa_device_new_from_spa_factory: SPA handle 'api.alsa.acp.device' could not be loaded; is it installed?
W 18:07:09.969232         s-monitors alsa.lua:392:createDevice: Failed to create 'api.alsa.acp.device' device
E 18:07:10.001026           spa.alsa ../spa/plugins/alsa/acp/alsa-ucm.c:1241:probe_volumes: Path Mic ACP LED is not a volume or mute control
E 18:07:10.001131           spa.alsa ../spa/plugins/alsa/acp/alsa-ucm.c:1241:probe_volumes: Path Mic ACP LED is not a volume or mute control
E 18:07:10.009981            default ../spa/plugins/bluez5/upower.c:54:upower_get_percentage_properties_reply: Failed to get percentage from UPower: org.freedesktop.DBus.Error.NameHasNoOwner
[1:48:03.215432217] [138103]  INFO IPAManager ipa_manager.cpp:137 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
[1:48:03.215665387] [138103]  INFO Camera camera_manager.cpp:327 libcamera v0.4.0
W 18:07:11.165901   s-monitors-utils monitor-utils.lua:111:create_cam_nodes: skipping device libcamera:\_SB_.PCI0.GPP0.RESA.RHUB.HSCM-2:1.0-04f2:b724
# Wireplumber was killed with ctrl-c here, but everything else continued to run fine.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3, NixOS, 25.05 (Warbler), 25.05.20250423.8a2f738`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source`

### Notify maintainers

@K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404511
