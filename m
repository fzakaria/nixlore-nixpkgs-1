From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nb: `nb shell` doesn't work (uses normal bash but should be using interactive bash?)
Date: Sat, 18 Jan 2025 14:56:01 +0000
Message-ID: <374606.c2599749971@nixpkgs.nixlore.dev>
In-Reply-To: <374606@nixpkgs.nixlore.dev>
References: <374606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374606#issuecomment-2599749971
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> up/down arrows in `nb shell` should work

~Try overriding the `bash` to `pkgs.bashInteractive`.~

Nixpkgs by default uses a stripped down version of bash (with less features) by default.

EDIT: Oh it looks like this doesn't import bash in its .nix file. Is that case you can manually wrap the binary with `wrapProgram` and use `--prefix` to put bashInteractive's bin path there.
