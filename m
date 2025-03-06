From: "minor1o" <minor1o@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/orca-slicer: does not run on gpu
Date: Thu, 06 Mar 2025 07:59:02 +0000
Message-ID: <387526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387526
X-GitHub-Login: minor1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

orca-slicer-v2.2.0-unstable is not being accelerated with only graphics in system - nvidia 30 series with proprietary drivers on kde6 with wayland 


### Steps to reproduce

configuration.nix
```
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];
  };
  hardware.graphics = {
    enable = true;
  };
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };
  environment.systemPackages = with pkgs; [
    orca-slicer
  ];
```
flake.nix
```
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };
  outputs = {self, nixpkgs, ...}@inputs: 
    let 
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in 
  {
    nixosConfigurations = {
      default = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
          modules = [
           configuration.nix
          ];
    };
    devShells.x86_64-linux.default = pkgs.mkShell {};
  }
```
[flake_lock.txt](https://github.com/user-attachments/files/19103681/flake_lock.txt)

### Expected behaviour

GPU 3D acceleration of orca-slicer is expected, because performance on CPU is quite bad

### Screenshots

_No response_

### Relevant log output

```console
(orca-slicer:17915): Gtk-CRITICAL **: 09:50:05.673: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:05.673: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:05.673: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:05.673: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:05.673: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:05.673: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:05.689: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:05.689: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:05.689: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:09.095: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:09.095: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:09.095: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:09.115: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:09.117: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.860: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.860: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.873: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.874: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.874: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.877: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.877: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.885: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.885: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.885: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:50:16.885: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.524: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.524: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:17915): Gtk-CRITICAL **: 09:53:57.549: gtk_widget_set_size_request: assertion 'width >= -1' failed
```

### Additional context

Have to run orca-slicer to be able to view preview and other tabs through command 
`nix --extra-experimental-features "nix-command flakes" run github:thiagokokada/nix-alien -- $(which orca-slicer)
`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250303.ba487db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source`


### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387526
