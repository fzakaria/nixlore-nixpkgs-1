From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-css-languageserver: init at 1.101.2
Date: Wed, 02 Jul 2025 08:44:58 +0000
Message-ID: <420715.c3026994782@nixpkgs.nixlore.dev>
In-Reply-To: <420715@nixpkgs.nixlore.dev>
References: <420715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420715#issuecomment-3026994782
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we cannot add an installCheck with a versionCheckHook.

First, the `vscode-css-languageserver` binary does not offer a --version (or similar) flag, so its version cannot be determined at runtime.
Second, the version field in the upstream [package.json](https://github.com/microsoft/vscode/blame/34854488d4c5bd1a7a370f734d7885e9c7f6d6ab/extensions/css-language-features/server/package.json#L4) is not maintained, so I use the matching VSCode version instead.
