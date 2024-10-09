From: "Echaleon" <Echaleon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Wed, 09 Oct 2024 02:33:36 +0000
Message-ID: <347315.c2401150760@nixpkgs.nixlore.dev>
In-Reply-To: <347315@nixpkgs.nixlore.dev>
References: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315#issuecomment-2401150760
X-GitHub-Login: Echaleon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you see if `system.swtich.enableNG = false` fixes the issue? we recently replaced `switch-to-configuration` with a rust reimplementation and there might be bugs

I am on 24.05 (only importing unstable for some specific packages), so system.switch.enable = false is default, but I also tried with it enabled, and it still hung with the same logs, and nearly `systemctl status` output:
```
           | |─nixos-rebuild-switch-to-configuration.service
           │ │ └─110006 /nix/store/cxi72wfnfg11g6zylrv0a5kkxm0ppvlc-nixos-system-argent-24.05.20241007.1bfbbbe/bin/switch-to-configuration switch
           │ ├─nixos-upgrade.service
           │ │ ├─109741 /nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash /nix/store/gr8i06n09q7p5x58vfdiq3wx1x0lpkq6-unit-script-nixos-upgrade-start/bin/nixos-upgrade-start
           │ │ ├─109967 /nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash /nix/store/sdg1fzgzwikr36p2zd36vfqmh281h1hl-nixos-rebuild/bin/nixos-rebuild switch --recreate-lock-file --commit-lock-file --flake /etc/nixos
           │ │ └─110005 systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER= --collect --no-ask-password --pipe --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/cxi72wfnfg11g6zylrv0a5kkxm0ppvlc-nixos-system-argent-24.05.20241007.1bfbbbe/bin/switch-to-configuration switch
```
Interestingly, with the old version I caught it's initial execution in systemctl spawning seemingly two instances of the command, which might be the issue?
```
           | |─nixos-upgrade.service
           │ │ ├─101737 /nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash /nix/store/gr8i06n09q7p5x58vfdiq3wx1x0lpkq6-unit-script-nixos-upgrade-start/bin/nixos-upgrade-start
           │ │ ├─101738 /nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash /nix/store/sdg1fzgzwikr36p2zd36vfqmh281h1hl-nixos-rebuild/bin/nixos-rebuild boot --recreate-lock-file --commit-lock-file --flake /etc/nixos --upgrade
           │ │ ├─102022 /nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash /nix/store/sdg1fzgzwikr36p2zd36vfqmh281h1hl-nixos-rebuild/bin/nixos-rebuild boot --recreate-lock-file --commit-lock-file --flake /etc/nixos --upgrade
           │ │ ├─102023 nix --extra-experimental-features "nix-command flakes" build "/etc/nixos#nixosConfigurations.\"argent\".config.system.build.toplevel" --recreate-lock-file --commit-lock-file --out-link /tmp/nixos-rebuild.87mkCn/result
           │ │ └─103601 nix --extra-experimental-features "nix-command flakes" build "/etc/nixos#nixosConfigurations.\"argent\".config.system.build.toplevel" --recreate-lock-file --commit-lock-file --out-link /tmp/nixos-rebuild.87mkCn/result
```
For reference, my nixos-upgrade.service is being generated:
```systemd
# /etc/systemd/system/nixos-upgrade.service
[Unit]
After=network-online.target
Description=NixOS Upgrade
Wants=network-online.target
X-StopOnRemoval=false

[Service]
Environment="HOME=/root"
Environment="LOCALE_ARCHIVE=/nix/store/c0v6ayqhwap6g8rdzibk9qqcljff1dji-glibc-locales-2.39-52/lib/locale/locale-archive"
Environment="NIX_PATH=nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels"
Environment="Environment="PATH=/nix/store/mr63za5vkxj0yip6wj3j9lya2frdm3zc-coreutils-9.5/bin:/nix/store/wqbq6prmrhgm19qqdqm3ijjbap9x74cn-gnutar-1.35/bin:/nix/store/kpabg6z89nfry6frc3p5m3zfmk94zyqn-xz-5.4.7-bin/bin:/nix/store/jpqm5igl1gmahp7lxx8j1dy874zvirgm-gzip-1.13/bin:/nix/store/qi21rq4si1x72ab1wc06h0mrp485i6r6-git-minimal-2.44.1/bin:/nix/store/x6b4rr799djkf8a2abwf59fadcbyasc1-nix-2.18.8/bin:/nix/store/1m888byzaqaig6azrrfpmjdyhg>...
Environment="TZDIR=/nix/store/b7ipdvixma2jn8xv50kl2i55pb7ccb7q-tzdata-2024a/share/zoneinfo"
X-RestartIfChanged=false
ExecStart=/nix/store/gr8i06n09q7p5x58vfdiq3wx1x0lpkq6-unit-script-nixos-upgrade-start/bin/nixos-upgrade-start
Type=oneshot
```
And the script:
```bash
#!/nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash
set -e
/nix/store/sdg1fzgzwikr36p2zd36vfqmh281h1hl-nixos-rebuild/bin/nixos-rebuild boot --recreate-lock-file --commit-lock-file --flake /etc/nixos --upgrade
booted="$(/nix/store/mr63za5vkxj0yip6wj3j9lya2frdm3zc-coreutils-9.5/bin/readlink /run/booted-system/{initrd,kernel,kernel-modules})"
built="$(/nix/store/mr63za5vkxj0yip6wj3j9lya2frdm3zc-coreutils-9.5/bin/readlink /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"

current_time="$(/nix/store/mr63za5vkxj0yip6wj3j9lya2frdm3zc-coreutils-9.5/bin/date +%H:%M)"

lower="05:00"
upper="07:30"

if [[ "${lower}" < "${upper}" ]]; then
  if [[ "${current_time}" > "${lower}" ]] && \
     [[ "${current_time}" < "${upper}" ]]; then
    do_reboot="true"
  else
    do_reboot="false"
  fi
else
  # lower > upper, so we are crossing midnight (e.g. lower=23h, upper=6h)
  # we want to reboot if cur > 23h or cur < 6h
  if [[ "${current_time}" < "${upper}" ]] || \
     [[ "${current_time}" > "${lower}" ]]; then
    do_reboot="true"
  else
    do_reboot="false"
  fi
fi


if [ "${booted}" = "${built}" ]; then
  /nix/store/sdg1fzgzwikr36p2zd36vfqmh281h1hl-nixos-rebuild/bin/nixos-rebuild switch --recreate-lock-file --commit-lock-file --flake /etc/nixos
elif [ "${do_reboot}" != true ]; then
  echo "Outside of configured reboot window, skipping."

else
  /nix/store/nswmyag3qi9ars0mxw5lp8zm0wv5zxld-systemd-255.9/bin/shutdown -r +1
fi
```
There might be a config issue, but aside from auto upgrade, my systems are working perfect on 24.05, and I can freely rebuild and upgrade the system with the command run.

> Also does this usually happens during boot?

It doesn't hang boot, but if the timer dictates autoupgrade needs to run, it can cause it to happen during boot. I will be able to log in however and see the upgrade service hung up. It more frequently happens when it runs off it's timer at 5am though.
