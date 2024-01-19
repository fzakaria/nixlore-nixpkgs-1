From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't add paths to XDG_DATA_DIRS before /run/current-system/sw/share
Date: Fri, 19 Jan 2024 15:12:58 +0000
Message-ID: <282076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282076
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Actual Behavior
```python
In [1]: from platformdirs import site_data_dir
In [2]: site_data_dir()
'/nix/store/0d8y8z780dpn9lnn3gw6bmyax1hf5x9f-gnome-settings-daemon-45.1/share'
```
```sh
❯ perl -p -e's/:/\n/g' <<< $XDG_DATA_DIRS
/nix/store/0d8y8z780dpn9lnn3gw6bmyax1hf5x9f-gnome-settings-daemon-45.1/share
/nix/store/gfp30ph6l28vz62ggcl7j2b5sp22j1hy-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0
/nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39/share/gsettings-schemas/gtk+3-3.24.39
/nix/store/srry3z6y26hvdr46v13sl0i20n9nkvic-libgnomekbd-3.28.1/share/gsettings-schemas/libgnomekbd-3.28.1
/nix/store/fv3hq3i74vqx20lni9lzr84h4qnvys3v-colord-1.4.6/share/gsettings-schemas/colord-1.4.6
/nix/store/yjjcyrvm46j7q7z50fnl1wnrbh86fkid-libgweather-4.4.0/share/gsettings-schemas/libgweather-4.4.0
/nix/store/0d8y8z780dpn9lnn3gw6bmyax1hf5x9f-gnome-settings-daemon-45.1/share/gsettings-schemas/gnome-settings-daemon-45.1
/run/current-system/sw/share
/nix/store/46g6vlqrxd80v4mz7hlvvhibbhyym8v9-gnome-mimeapps/share
/nix/store/s2z7sf8vs420i0l8c45brgpmv49kh38q-desktops/share
/home/wzy/.nix-profile/share
/nix/profile/share
/home/wzy/.local/state/nix/profile/share
/etc/profiles/per-user/wzy/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/xfb4mv7zabj9wwfqy21yxmvkxbnnvrbz-gnome-shell-45.3/share/gsettings-schemas/gnome-shell-45.3
/nix/store/q5bflv6km2d30f3hsz63ggmn7plyql7l-gnome-shell-extensions-45.2/share/gsettings-schemas/gnome-shell-extensions-45.2
/nix/store/wcfb9jx6v9dj2k625qd0ki0n33jbrbjr-gnome-session-45.0/share
/nix/store/gfp30ph6l28vz62ggcl7j2b5sp22j1hy-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0
/nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39/share/gsettings-schemas/gtk+3-3.24.39
/nix/store/0d8y8z780dpn9lnn3gw6bmyax1hf5x9f-gnome-settings-daemon-45.1/share/gsettings-schemas/gnome-settings-daemon-45.1
/nix/store/wcfb9jx6v9dj2k625qd0ki0n33jbrbjr-gnome-session-45.0/share/gsettings-schemas/gnome-session-45.0
/nix/store/xfb4mv7zabj9wwfqy21yxmvkxbnnvrbz-gnome-shell-45.3/share
```
## Expected Behavior
```python
In [1]: from platformdirs import site_data_dir
In [2]: site_data_dir()
'/run/current-system/sw/share'
```
```sh
❯ perl -p -e's/:/\n/g' <<< $XDG_DATA_DIRS
/run/current-system/sw/share
/nix/store/46g6vlqrxd80v4mz7hlvvhibbhyym8v9-gnome-mimeapps/share
/nix/store/s2z7sf8vs420i0l8c45brgpmv49kh38q-desktops/share
/home/wzy/.nix-profile/share
/nix/profile/share
/home/wzy/.local/state/nix/profile/share
/etc/profiles/per-user/wzy/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/xfb4mv7zabj9wwfqy21yxmvkxbnnvrbz-gnome-shell-45.3/share/gsettings-schemas/gnome-shell-45.3
/nix/store/q5bflv6km2d30f3hsz63ggmn7plyql7l-gnome-shell-extensions-45.2/share/gsettings-schemas/gnome-shell-extensions-45.2
/nix/store/wcfb9jx6v9dj2k625qd0ki0n33jbrbjr-gnome-session-45.0/share
/nix/store/gfp30ph6l28vz62ggcl7j2b5sp22j1hy-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0
/nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39/share/gsettings-schemas/gtk+3-3.24.39
/nix/store/0d8y8z780dpn9lnn3gw6bmyax1hf5x9f-gnome-settings-daemon-45.1/share/gsettings-schemas/gnome-settings-daemon-45.1
/nix/store/wcfb9jx6v9dj2k625qd0ki0n33jbrbjr-gnome-session-45.0/share/gsettings-schemas/gnome-session-45.0
/nix/store/xfb4mv7zabj9wwfqy21yxmvkxbnnvrbz-gnome-shell-45.3/share
/nix/store/0d8y8z780dpn9lnn3gw6bmyax1hf5x9f-gnome-settings-daemon-45.1/share
/nix/store/gfp30ph6l28vz62ggcl7j2b5sp22j1hy-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0
/nix/store/8yicinmsnqmlkgvmzh468bi0bsap0fix-gtk+3-3.24.39/share/gsettings-schemas/gtk+3-3.24.39
/nix/store/srry3z6y26hvdr46v13sl0i20n9nkvic-libgnomekbd-3.28.1/share/gsettings-schemas/libgnomekbd-3.28.1
/nix/store/fv3hq3i74vqx20lni9lzr84h4qnvys3v-colord-1.4.6/share/gsettings-schemas/colord-1.4.6
/nix/store/yjjcyrvm46j7q7z50fnl1wnrbh86fkid-libgweather-4.4.0/share/gsettings-schemas/libgweather-4.4.0
/nix/store/0d8y8z780dpn9lnn3gw6bmyax1hf5x9f-gnome-settings-daemon-45.1/share/gsettings-schemas/gnome-settings-daemon-45.1
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

- system: `"x86_64-linux"`
- host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05pre572380.842d9d80cfd4`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.1`
- channels(wzy): `"json-c-0.16, librime-1.8.5"`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282076
