From: "chunjiw" <chunjiw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: code-server
Date: Sat, 10 Feb 2024 01:07:26 +0000
Message-ID: <286166.c1936787011@nixpkgs.nixlore.dev>
In-Reply-To: <286166@nixpkgs.nixlore.dev>
References: <286166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286166#issuecomment-1936787011
X-GitHub-Login: chunjiw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the suggestion, I have 8GB ram in the VM, indeed it seems not enough, memory usage can be as high as 7.3 GB during build. I doubled the RAM, but then I got another error during build:
```
error: builder for '/nix/store/d77dl41r3kk6qk31sl1gnzvjp3r0g1h2-code-server-4.19.1.drv' failed with exit code 1;
       last 10 log lines:
       > warning npm-shrinkwrap.json found. This will not be updated or respected. See https://yarnpkg.com/en/docs/migrating-from-npm for more information.
       > [1/4] Resolving packages...
       > error An unexpected error occurred: "https://registry.yarnpkg.com/@microsoft%2f1ds-core-js: getaddrinfo EAI_AGAIN registry.yarnpkg.com".
       > info If you think this is a bug, please open a bug report with the information provided in "/nix/store/2dh9n6z77aimxf41s540lmjgczi84vy8-code-server-4.19.1/libexec/code-server/lib/vscode/yarn-error.log".
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       > You may not have the required dependencies to build the native modules.
       > Please see https://github.com/coder/code-server/blob/main/docs/npm.md
       > error Command failed with exit code 1.
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       > 
       For full logs, run 'nix log /nix/store/d77dl41r3kk6qk31sl1gnzvjp3r0g1h2-code-server-4.19.1.drv'.
error: 1 dependencies of derivation '/nix/store/skyfhdqz489rd3wczl0ilbji5f4q89p2-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a53jvj76q83mhnp8nxik2s5amp9izwj2-nixos-system-nixplay-24.05.20240131.b8b232a.drv' failed to build
```
