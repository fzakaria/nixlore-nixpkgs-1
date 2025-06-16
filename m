From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: power-profiles-daemon
Date: Mon, 16 Jun 2025 20:08:15 +0000
Message-ID: <417341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417341
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable-Small (25.11)

### Steps to reproduce

- Rebuild on Unstable-Small

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/300237153

### Relevant log output

```console
❯ nixos-rebuild switch --sudo
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
trace: evaluation warning: codebam profile: stylix: qt: `config.stylix.targets.qt.platform` other than 'qtct' are currently unsupported: kde6. Support may be added in the future.
trace: evaluation warning: makano profile: stylix: qt: `config.stylix.targets.qt.platform` other than 'qtct' are currently unsupported: kde6. Support may be added in the future.
error: builder for '/nix/store/alcgldvn8l00wz8rf9n7g41hwzcg8fl5-power-profiles-daemon-0.30.drv' failed with exit code 7;
       last 25 log lines:
       > 122/127 Tests.test_trickle_charge_system                                                           OK              3.92s
       > 123/127 Tests.test_powerprofilesctl_set_get_commands                                               OK             11.64s
       > 124/127 Tests.test_unknown_action                                                                  OK              4.48s
       > 125/127 Tests.test_vanishing_hold                                                                  OK              5.43s
       > 126/127 Tests.test_unknown_list_argument                                                           OK              5.48s
       > 127/127 Tests.test_powerprofilesctl_configure_battery_aware_command                                OK             13.50s
       >
       > Summary of Failures:
       >
       >  71/127 Tests.test_amd_pstate_passive                                                     FAIL            9.16s   exit status 1
       >  72/127 Tests.test_amd_pstate_balance                                                     FAIL           10.22s   exit status 1
       >  73/127 Tests.test_amd_pstate                                                             FAIL           10.50s   exit status 1
       >  74/127 Tests.test_amd_pstate_upower                                                      FAIL            9.54s   exit status 1
       >  75/127 Tests.test_amd_pstate_boost                                                       FAIL           10.58s   exit status 1
       >  76/127 Tests.test_amd_pstate_state_machine                                               FAIL            9.63s   exit status 1
       >  78/127 Tests.test_amd_pstate_min_freq                                                    FAIL           10.60s   exit status 1
       >
       > Ok:                 120
       > Expected Fail:      0
       > Fail:               7
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            0
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/alcgldvn8l00wz8rf9n7g41hwzcg8fl5-power-profiles-daemon-0.30.drv'.
error: 1 dependencies of derivation '/nix/store/35vm4bhzi5vkxlpha1phff6x74dn5q54-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ihvpidg5ax35az8mv4g93b9nb02wqk5y-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hh3dwhab6jwxdpnqrcx2jbbbiak0kdss-user-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3g290rcgrqrs45lnrb1ycd57p5hmrxny-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dk9rb9ca1mznpa7v8pzb65y0y016cad1-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m5x4g06kl9ijpwd06piii0y32kgwkzv4-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fbycgbjha8k3zimk3c3nfd39g92l42q9-system-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sp95gkiqhsj13glvkjx5dpwr0wzlfzh4-system-shutdown.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wjm13a9sn6hb2vgkx5qfndd9gsm2f5wq-user-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ds1vy6r7sb3l104l05hmh11x32hv1xw4-power-profiles-daemon-0.30_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/phj814zlbygxlhxqzhqg5d77380lz9yy-man-paths.drv' failed to build
error: 9 dependencies of derivation '/nix/store/xzkdnc7vdx3xrq9qjkys0g7v7nk6amdc-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c5353vmx9d3glapha3mqagm7yxnrwyg7-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bdflwbfp458r6swmcw0zhhz9zsmg49l8-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8kknfz2r2n7vyzlswxzk6vxqlm05nbp1-X-Restart-Triggers-systemd-udevd.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y26m9hz3wf45ixrm529swgxrvd1q6n9l-X-Restart-Triggers-dbus.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jn490ycgcw0w2a6c799fs8dc2qid899x-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zc5ccq612iadvgnrncyfgdgjsi1dhn73-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/flzs6vqx04andqviwirqa8hlf6d99agy-nixos-system-nixos-desktop-25.11.20250616.5804288.drv' failed to build
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///etc/nixos#nixosConfigurations."nixos-desktop".config.system.build.toplevel', '--no-link']' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250615.0fbc85d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250615-7453e29
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/codebam/.config/nix/nix.conf:/nix/store/g6zzwbw25w2wwh1gb680871bxa7hfny4-stylix-kde-config/nix/nix.conf:/home/codebam/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/codebam/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/codebam/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/codebam/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/l0c82c26z8xl53xhy2r0y099nnl14r76-lix-2.94.0-dev-pre20250615-7453e29/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0svcklj4v68p5ipx04a832z4hr8c8lv9-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417341
