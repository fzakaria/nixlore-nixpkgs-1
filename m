From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions-update: improve
Date: Sun, 30 Mar 2025 19:12:09 +0000
Message-ID: <394390.c2764703633@nixpkgs.nixlore.dev>
In-Reply-To: <394390@nixpkgs.nixlore.dev>
References: <394390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394390#issuecomment-2764703633
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on my mac:
```
copying path '/nix/store/gpzxw7pf20bc8xq7644mc5lgrxdpaq2b-nix-update-1.10.0' from 'https://cache.nixos.org'...
2025-03-30 20:20:23.383 | DEBUG    | __main__:execute_command:80 - Executing command: ['nix', 'eval', '--raw', '-f', '.', 'vscode.version']
2025-03-30 20:20:24.339 | DEBUG    | __main__:execute_command:80 - Executing command: ['nix', 'eval', '--raw', '-f', '.', 'vscode-extensions.visualjj.visualjj.version']
2025-03-30 20:20:25.092 | DEBUG    | __main__:execute_command:80 - Executing command: ['nix', 'eval', '--raw', '-f', '.', 'vscode-extensions.visualjj.visualjj.vscodeExtPublisher']
2025-03-30 20:20:25.843 | DEBUG    | __main__:execute_command:80 - Executing command: ['nix', 'eval', '--raw', '-f', '.', 'vscode-extensions.visualjj.visualjj.vscodeExtName']
2025-03-30 20:20:26.592 | DEBUG    | __main__:execute_command:80 - Executing command: ['nix', 'eval', '--raw', '-f', '.', 'system']
2025-03-30 20:20:27.337 | DEBUG    | __main__:execute_command:80 - Executing command: ['nix', 'eval', '--json', '-f', '.', 'vscode-extensions.visualjj.visualjj.meta.platforms']
2025-03-30 20:20:28.086 | INFO     | __main__:__init__:70 - VSCode version: 1.98.2
2025-03-30 20:20:28.086 | INFO     | __main__:__init__:71 - Extension Marketplace ID: visualjj.visualjj
2025-03-30 20:20:28.086 | INFO     | __main__:__init__:72 - Extension Current Version: 0.13.6
2025-03-30 20:20:28.086 | DEBUG    | __main__:execute_command:80 - Executing command: ['vsce', 'show', 'visualjj.visualjj', '--json']
2025-03-30 20:20:29.915 | INFO     | __main__:run:348 - Total versions found for visualjj.visualjj: 20
2025-03-30 20:20:29.916 | DEBUG    | __main__:find_compatible_extension_version:211 - Testing extension version: 0.14.1 with VSCode 1.98.2 (constraint: ^1.63.0)
2025-03-30 20:20:29.916 | DEBUG    | __main__:execute_command:80 - Executing command: ['semver', '1.98.2', '-r', '>=1.63.0']
2025-03-30 20:20:29.992 | INFO     | __main__:find_compatible_extension_version:226 - Compatible version found: 0.14.1
2025-03-30 20:20:29.992 | DEBUG    | __main__:execute_command:80 - Executing command: ['semver', '0.13.6', '-r', '<0.14.1']
2025-03-30 20:20:30.069 | DEBUG    | __main__:execute_command:80 - Executing command: ['nix', 'edit', '--extra-experimental-features', 'nix-command', '-f', '.', 'vscode-extensions.visualjj.visualjj']
2025-03-30 20:20:30.823 | DEBUG    | __main__:execute_command:80 - Executing command: ['nix-update', 'vscode-extensions.visualjj.visualjj', '--version', '0.14.1', '--override-filename', '/Users/pol/nixpkgs/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix', '--system', 'x86_64-darwin']
pol@imac-x86 ~/nixpkgs (vscode-extensions-update)>
```
But if I understand correctly, it is not possible to update all the extension platforms from, let's say, a `x86_64-linux` then ? It must be run on the specific platform?
