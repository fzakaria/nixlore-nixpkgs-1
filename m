From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jira-cli-go: add fish completions
Date: Sun, 08 Sep 2024 11:59:23 +0000
Message-ID: <339509.rc1749205558@nixpkgs.nixlore.dev>
In-Reply-To: <339509.patch.0b8ac40f5672@nixpkgs.nixlore.dev>
References: <339509@nixpkgs.nixlore.dev> <339509.patch.0b8ac40f5672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339509#discussion_r1749205558
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jira-cli-go/default.nix b/pkgs/development/tools/jira-cli-go/default.nix
> @@ -37,6 +37,7 @@ buildGoModule rec {
>    postInstall = ''

Fix cross compilation:
```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
