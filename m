From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: unstable-2023-10-01 -> 1.32.2
Date: Thu, 15 Feb 2024 20:14:35 +0000
Message-ID: <286163.c1947236964@nixpkgs.nixlore.dev>
In-Reply-To: <286163@nixpkgs.nixlore.dev>
References: <286163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286163#issuecomment-1947236964
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fails on `x86_64-linux` for me with "No Plugins" modal on startup.

Startup log
```
[22:07:23] [INFO]  [main]       Welcome to ImHex 1.32.2!
[22:07:23] [INFO]  [main]       Compiled using commit Unknown@Unknown
[22:07:23] [INFO]  [main]       Running on Linux 6.7.1 #1-NixOS SMP PREEMPT_DYNAMIC Sat Jan 20 10:53:02 UTC 2024 (x86_64)
[22:07:23] [INFO]  [main]       Native scaling set to: 1.0
[22:07:23] [INFO]  [main]       Using 'AMD' GPU
[22:07:23] [INFO]  [main]       Task 'Setting up environment' finished successfully in 0 ms
[22:07:23] [INFO]  [main]       Task 'Creating directories' finished successfully in 3 ms
[22:07:23] [INFO]  [main]       Task 'Loading settings' finished successfully in 0 ms
[22:07:23] [INFO]  [main]       Loading plugin 'ui.hexpluglib'
[22:07:23] [ERROR] [libimhex]   Loading plugin 'ui.hexpluglib' failed: /nix/store/azsliqvri4lqzxvgqnj4802vhjci8mi7-imhex-1.32.2/lib/imhex/plugins/ui.hexpluglib: undefined symbol: _ZN3hex15ContentRegistry8Language15addLocalizationERKN8nlohmann16json_abi_v3_11_310basic_jsonISt3mapSt6vectorNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEblmdSaNS3_14adl_serializerES6_IhSaIhEEvEE!
[22:07:23] [INFO]  [main]       Loading plugin 'builtin.hexplug'
[22:07:23] [ERROR] [libimhex]   Loading plugin 'builtin.hexplug' failed: ui.hexpluglib: cannot open shared object file: No such file or directory!
[22:07:23] [INFO]  [main]       Loading plugin 'decompress.hexplug'
[22:07:23] [ERROR] [libimhex]   Loading plugin 'decompress.hexplug' failed: ui.hexpluglib: cannot open shared object file: No such file or directory!
[22:07:23] [INFO]  [main]       Loading plugin 'disassembler.hexplug'
[22:07:23] [ERROR] [libimhex]   Loading plugin 'disassembler.hexplug' failed: ui.hexpluglib: cannot open shared object file: No such file or directory!
[22:07:23] [INFO]  [main]       Loading plugin 'hashes.hexplug'
[22:07:23] [ERROR] [libimhex]   Loading plugin 'hashes.hexplug' failed: /nix/store/azsliqvri4lqzxvgqnj4802vhjci8mi7-imhex-1.32.2/lib/imhex/plugins/hashes.hexplug: undefined symbol: _ZN3hex15ContentRegistry8Language15addLocalizationERKN8nlohmann16json_abi_v3_11_310basic_jsonISt3mapSt6vectorNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEblmdSaNS3_14adl_serializerES6_IhSaIhEEvEE!
[22:07:23] [INFO]  [main]       Loading plugin 'script_loader.hexplug'
[22:07:23] [ERROR] [libimhex]   Loading plugin 'script_loader.hexplug' failed: ui.hexpluglib: cannot open shared object file: No such file or directory!
[22:07:23] [INFO]  [main]       Loading plugin 'visualizers.hexplug'
[22:07:23] [ERROR] [libimhex]   Loading plugin 'visualizers.hexplug' failed: /nix/store/azsliqvri4lqzxvgqnj4802vhjci8mi7-imhex-1.32.2/lib/imhex/plugins/visualizers.hexplug: undefined symbol: _ZN3hex15ContentRegistry8Language15addLocalizationERKN8nlohmann16json_abi_v3_11_310basic_jsonISt3mapSt6vectorNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEblmdSaNS3_14adl_serializerES6_IhSaIhEEvEE!
[22:07:23] [INFO]  [main]       Loading plugin 'yara_rules.hexplug'
[22:07:23] [ERROR] [libimhex]   Loading plugin 'yara_rules.hexplug' failed: ui.hexpluglib: cannot open shared object file: No such file or directory!
[22:07:23] [ERROR] [main]       No plugins found!
[22:07:23] [WARN]  [main]       Task 'Loading plugins' finished unsuccessfully in 5 ms
[22:07:23] [INFO]  [main]       ImHex fully started in 8ms
[22:07:23] [WARN]  [main]       All tasks finished, but some failed
[22:07:55] [INFO]  [main]       Exit task 'Saving settings' finished successfully
[22:07:55] [INFO]  [main]       Exit task 'Cleaning up shared data' finished successfully
[22:07:55] [INFO]  [main]       Exit task 'Unloading plugins' finished successfully
[22:07:55] [INFO]  [main]       Exit task 'Deleting old files' finished successfully
```
