From: "Eddio0141" <Eddio0141@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb needs an easy way to specify python packages to be added
Date: Wed, 24 Jul 2024 05:01:53 +0000
Message-ID: <329579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329579
X-GitHub-Login: Eddio0141
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to use lldb for ghidra for debugging
This doesn't work as ghidra uses a python script on lldb, which requires the `psutil` module and fails to start debugging because of it

I thought if I override `python3` for lldb to include the `psutil` module, it would include that python package for the lldb's scripting environment but that doesn't work as I thought
There is no indication on how to modify what python packages are available for lldb's scripting environment, and no comments on `lldb.nix` to show how to do this

It would be great if this is possible through overriding, so I'm able to run whatever python scripts for lldb

### Steps to reproduce
- Start `lldb`
- Run the `script` command
- `import psutil`
This gives the error `ModuleNotFoundError: No module named 'psutil'`

---
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240701.262a6fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/6vwccppgzmn03wklp58k9fcndw2h7cwn-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329579
