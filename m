From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jdt-language-server fails to initialize Gradle workspace
Date: Tue, 19 Mar 2024 12:55:08 +0000
Message-ID: <297180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297180
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`jdt-language-server` is not fully usable in NixOS 23.11 as Gradle fails due to Java version incompatibility.

Eclipse JDT language server configured to use `jdk`

https://github.com/NixOS/nixpkgs/blob/79baff8812a0d68e24a836df0a364c678089e2c7/pkgs/development/tools/language-servers/jdt-language-server/default.nix#L5

And it is by default `jdk19` as per

https://github.com/NixOS/nixpkgs/blob/79baff8812a0d68e24a836df0a364c678089e2c7/pkgs/top-level/all-packages.nix#L16469

And there are no overrides for `jdt-language-server` in `top-level/all-packages.nix`

https://github.com/NixOS/nixpkgs/blob/79baff8812a0d68e24a836df0a364c678089e2c7/pkgs/top-level/all-packages.nix#L18377

### Steps To Reproduce
Steps to reproduce the behavior:
1. Using home-manager try to configure `nvim-jdtls`
    ```nix
    programs.neovim.plugins = with pkgs.vimPlugins; [
      nvim-jdtls  # rest configuration in ftplugin/java.lua
    ];
    home.packages = with pkgs; [ jdk gradle jdt-language-server ];
    ```
    ```lua
    -- ftplugin/java.lua
    local config = {
      cmd = {
        'jdt-language-server',
        "-configuration", vim.fn.expand("$HOME/.cache/jdtls/config"),
        "-data", vim.fn.expand("$HOME/.cache/jdtls/workspace"),
      },
      root_dir = vim.fs.dirname(vim.fs.find({'gradlew', '.git', 'mvnw'}, { upward = true })[1]),
    }
    require('jdtls').start_or_attach(config)
    ```
2. Clear Gradle and JDT cache to ensure previous setup is not interfering. E.g. `rm -rvf ~/.cache/jdtls ~/.gradle`.
2. Open some simple Java file and wait for a bit. For me last message shown was "80% Starting Java Language Server".
3. Check logs via `:JdtShowLogs`
4. In opened `~/.cache/jdtls/workspace/.metadata/.log` notice errors
```
!MESSAGE Importing Gradle project(s)
...
!MESSAGE Initialization failed 
!STACK 0
org.eclipse.core.runtime.AssertionFailedException: assertion failed: Marker property value is too long: org.gradle.tooling.BuildActionFailureException: The supplied phased action failed with an exception.
	at org.gradle.tooling.internal.consumer.connection.PhasedActionAwareConsumerConnection.run(PhasedActionAwareConsumerConnection.java:58)
	at org.gradle.tooling.internal.consumer.connection.ParameterValidatingConsumerConnection.run(ParameterValidatingConsumerConnection.java:62)
	at org.gradle.tooling.internal.consumer.DefaultPhasedBuildActionExecuter$1.run(DefaultPhasedBuildActionExecuter.java:78)
...
!MESSAGE Error occured while building workspace. Details: 
 message: The supplied phased action failed with an exception.
Could not open init generic class cache for initialization script '/home/mykola/.cache/jdtls/config/org.eclipse.osgi/51/0/.cp/gradle/init/init.gradle' (/home/mykola/.gradle/caches/7.4.2/scripts/7s4n1zerenary6wu67e7f3xej).
Could not compile initialization script '/home/mykola/.cache/jdtls/config/org.eclipse.osgi/51/0/.cp/gradle/init/init.gradle'.
startup failed:
General error during conversion: Unsupported class file major version 63
java.lang.IllegalArgumentException: Unsupported class file major version 63
	at groovyjarjarasm.asm.ClassReader.<init>(ClassReader.java:199)
...
```
Note that major version 63 corresponds to Java 19.

### Expected behavior

A clear and concise description of what you expected to happen.
```
...
!MESSAGE Initializing Java Language Server 1.26.0.202307271613
...
!MESSAGE Importing Gradle project(s)
...
!MESSAGE Workspace initialized in 4098ms
...
```
*(no errors)*

### Additional context

Overriding `jdk` to use `jdk17` (matching Gradle version) makes it work
```nix
        # Gradle only supports JDK 8/11/17
        # switching versions may require: rm -rf ~/.cache/jdtls ~/.gradle
        (jdt-language-server.override { jdk = jdk17; })
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```sh
nix shell nixpkgs\#nix-info --command nix-info -m
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 23.11 (Tapir), 23.11.20240301.79baff8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-21.11.334684.1158f346391"`
 - channels(mykola): `"nixpkgs-unstable-21.11pre310022.14b0f20fa1f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Latest update of `nixpkgs` for home manger: `79baff8812a0d68e24a836df0a364c678089e2c7` 2024-03-01T17:18:46 CET

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297180
