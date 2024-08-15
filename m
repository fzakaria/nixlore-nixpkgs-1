From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Thu, 15 Aug 2024 13:08:49 +0000
Message-ID: <285941.c2291237903@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2291237903
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please migrate package:

From:
> pkgs/development/tools/godot/4/mono/default.nix

To:
> pkgs/by-name/go/godot_4-mono/package.nix

Naming package here is tricky for having nested versions. The separator to be used between package name and version is `_`. Meaning, we should be using `godot_4` (since godot_4_1, godot_3, etc). We need to accommodate multiple godot versions. If this is a 'discrete' package it could not have godot `_` but then, whenever godot has multiple versions, it should have `_` as separator then. And then, there is a difference between the godot version and the mono versions (if that may happen). It's not a  perfect answer but we should still use `_` as package name / version as separator since that is the convention.

So far, we have used:
> pkgs/by-name/go/godot_4-export-templates/
