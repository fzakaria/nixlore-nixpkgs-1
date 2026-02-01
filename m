From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Sun, 01 Feb 2026 23:25:01 +0000
Message-ID: <343210.c3832262931@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3832262931
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode Thanks for clarifying. There is one dependency that is still not resolving  even though I'm providing it, `antlr4`: https://paste.linuxlounge.net/P4. This  dependency is not specified in the main `Package.swift` of the aerospace repo, but in a subdirectory called ShellParserGenerated. Should `swiftpmhook` be able to handle this as well?
```
warning: 'shellparsergenerated': Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
Fetching https://github.com/antlr/antlr4
warning: 'antlr4': skipping cache due to an error: Failed to clone repository https://github.com/antlr/antlr4:
error: Failed to clone repository https://github.com/antlr/antlr4:
error: builder for '/nix/store/3xpj9z9ilq3ybvq2rdn32g7g42rc5hgm-aerospace-0.20.0-Beta.drv' failed with exit code 1;
```
