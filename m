From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?`dotnet-sdk`=E2=80=99s_update_script_fails_if_path_to_Nixpkgs_c?= =?utf-8?q?ontains_spaces?=
Date: Sun, 22 Dec 2024 17:22:02 +0000
Message-ID: <367413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367413
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`dotnet-sdk`’s update script fails if the path to your Nixpkgs clone contains spaces.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Clone the Nixpkgs repo into a directory that contains spaces by running this command:
    ```
    git clone https://github.com/NixOS/nixpkgs.git 'Path that contains spaces'
    ```
2. Change directory into the Nixpkgs repo:

    ```
    cd 'Path that contains spaces'
    ```
3. Run `dotnet-sdk`’s update script:

    ```
    nix-shell maintainers/scripts/update.nix --argstr skip-prompt true --argstr package dotnet-sdk
    ```
## Expected behavior

<pre><samp>
Going to be running update for following packages:
 - dotnet-sdk-wrapped-8.0.404

Running update for:
 - dotnet-sdk-wrapped-8.0.404: UPDATING ...
 - dotnet-sdk-wrapped-8.0.404: DONE.

Packages updated!
</samp></pre>

## Actual behavior

<pre><samp>
Going to be running update for following packages:
 - dotnet-sdk-wrapped-8.0.404

Running update for:
 - dotnet-sdk-wrapped-8.0.404: UPDATING ...
 - dotnet-sdk-wrapped-8.0.404: ERROR

--- SHOWING ERROR LOG FOR dotnet-sdk-wrapped-8.0.404 ----------------------

error:
       … while calling the 'deepSeq' builtin
         at «string»:6:21:
            5|                 fetchNupkg = { ... }: {};
            6|             }); (x: builtins.deepSeq x x) [
             |                     ^
            7|                 runtime_8_0.version

       … while calling the 'import' builtin
         at «string»:1:7:
            1| with (import /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/pkgs/development/compilers/dotnet/versions/8.0.nix {
             |       ^
            2|                 buildAspNetCore = { ... }: {};

       error: path '/home/jayman/Documents/Home/VC/Git/Partially' does not exist
/home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/pkgs/development/compilers/dotnet/update.sh: line 295: versions[0]: unbound variable

--- SHOWING ERROR LOG FOR dotnet-sdk-wrapped-8.0.404 ----------------------
The update script for dotnet-sdk-wrapped-8.0.404 failed with exit code 1
</samp></pre>

## Screenshots

## Additional context

## Metadata

<pre><samp> - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 24.11 (Vicuna), 24.11.711615.1c6e20d41d6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

</samp></pre>

## Notify maintainers

- @kuznero
- @mdarocha
- @corngood

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367413
